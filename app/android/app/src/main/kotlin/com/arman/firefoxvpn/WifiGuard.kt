package com.arman.firefoxvpn

import android.Manifest
import android.content.Context
import android.content.SharedPreferences
import android.net.ConnectivityManager
import android.net.Network
import android.net.NetworkCapabilities
import android.net.VpnService
import android.net.wifi.WifiManager
import android.os.Handler
import android.os.Looper
import android.util.Log

/**
 * The Wi-Fi guard: the phone's own networks answering the tunnel's rules.
 *
 * Three rules, each the user's own switch:
 *  - connect when the phone joins a Wi-Fi that is not trusted;
 *  - connect when the phone falls back to mobile data;
 *  - stand down on the networks the user marked trusted (home is home).
 *
 * The rules live in this file's own preferences; the UI writes them over
 * the app's channel and this object reads them. The listener runs as long
 * as the process does: the tunnel on holds the process (the service is
 * foreground), and the app open or in recents does the same. A process
 * Android ended with the tunnel off applies the rules once more when the
 * app opens — the registration's first look answers the network the phone
 * stands on. A turn-off by the app's own hand holds the connect rules back
 * on the same network for a while, so the user's word wins.
 */
object WifiGuard {
    private const val TAG = "WifiGuard"
    private const val PREFS = "wifi_guard"

    /** Connect when the phone joins a Wi-Fi that is not trusted. */
    private const val ON_WIFI = "connect_on_wifi"

    /** Connect when the phone falls back to mobile data. */
    private const val ON_CELL = "connect_on_cellular"

    /** The tunnel stands down where the network below is trusted. */
    private const val LEAVE_TRUSTED = "leave_trusted"

    /** The trusted networks' names (the SSIDs, unquoted). */
    private const val TRUSTED = "trusted_networks"

    /** The last hand turn-off: the network it happened on, and when. */
    private const val SUPPRESSED_SSID = "suppressed_ssid"
    private const val SUPPRESSED_AT = "suppressed_at"

    /** How long a hand turn-off holds the connect rules on that network. */
    private const val SUPPRESS_MS = 30 * 60 * 1000L

    /** The settle after the network's last word, so a flapping Wi-Fi does not march the tunnel up and down. */
    private const val SETTLE_MS = 1_500L

    private var registered = false
    private var pending: Runnable? = null
    private var lastKey = ""
    private val main = Handler(Looper.getMainLooper())

    private fun prefs(context: Context): SharedPreferences =
        context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)

    fun trusted(context: Context): Set<String> =
        prefs(context).getStringSet(TRUSTED, emptySet()) ?: emptySet()

    /** Everything the page shows, in one map. */
    fun state(context: Context): Map<String, Any?> {
        val caps = activeCaps(context)
        val onWifi = caps?.hasTransport(NetworkCapabilities.TRANSPORT_WIFI) == true
        val onCell = caps?.hasTransport(NetworkCapabilities.TRANSPORT_CELLULAR) == true
        val ssid = if (onWifi) currentSsid(context) else null
        val p = prefs(context)
        val location = runCatching {
            context.checkSelfPermission(Manifest.permission.ACCESS_FINE_LOCATION) ==
                android.content.pm.PackageManager.PERMISSION_GRANTED
        }.getOrDefault(false)
        return mapOf(
            "onWifi" to onWifi,
            "onCell" to onCell,
            "ssid" to ssid,
            "tunnel" to CoreService.on,
            "connected" to CoreService.connected,
            "locationAllowed" to location,
            // The system's location services: the Wi-Fi's name hides
            // behind them too — the permission alone is not enough, and
            // the page carries the word (and the door) when they stand
            // off, so "no name" stops reading as "the guard broke".
            "locationServices" to locationServices(context),
            "connectOnWifi" to p.getBoolean(ON_WIFI, false),
            "connectOnCellular" to p.getBoolean(ON_CELL, false),
            "leaveTrusted" to p.getBoolean(LEAVE_TRUSTED, false),
            "trusted" to trusted(context).toList(),
            "isTrusted" to (ssid != null && ssid in trusted(context)),
        )
    }

    /** Whether the system's location services stand on: the SSID hides
        without them even where the permission stands. */
    private fun locationServices(context: Context): Boolean = runCatching {
        android.provider.Settings.Secure.getInt(
            context.contentResolver,
            android.provider.Settings.Secure.LOCATION_MODE,
        ) != android.provider.Settings.Secure.LOCATION_MODE_OFF
    }.getOrDefault(true)

    fun setConnectOnWifi(context: Context, on: Boolean) {
        prefs(context).edit().putBoolean(ON_WIFI, on).apply()
        evaluate(context)
    }

    fun setConnectOnCellular(context: Context, on: Boolean) {
        prefs(context).edit().putBoolean(ON_CELL, on).apply()
        evaluate(context)
    }

    fun setLeaveTrusted(context: Context, on: Boolean) {
        prefs(context).edit().putBoolean(LEAVE_TRUSTED, on).apply()
        evaluate(context)
    }

    fun addTrusted(context: Context, ssid: String) {
        val clean = ssid.trim().trim('"')
        if (clean.isEmpty()) return
        prefs(context).edit().putStringSet(TRUSTED, trusted(context) + clean).apply()
        evaluate(context)
    }

    fun removeTrusted(context: Context, ssid: String) {
        prefs(context).edit().putStringSet(TRUSTED, trusted(context) - ssid).apply()
        evaluate(context)
    }

    /**
     * The app's own hand turned the tunnel off: the connect rules keep off
     * this network for a while, so the user's word is not undone under
     * their finger. The next network the phone joins asks again.
     */
    fun suppress(context: Context) {
        val caps = activeCaps(context)
        val ssid = if (caps?.hasTransport(NetworkCapabilities.TRANSPORT_WIFI) == true) {
            currentSsid(context) ?: ""
        } else {
            ""
        }
        prefs(context).edit()
            .putString(SUPPRESSED_SSID, ssid)
            .putLong(SUPPRESSED_AT, System.currentTimeMillis())
            .apply()
    }

    /** Registers the default-network callback once for this process. */
    fun register(context: Context) {
        if (registered) return
        registered = true
        val app = context.applicationContext
        try {
            val cm = app.getSystemService(Context.CONNECTIVITY_SERVICE) as ConnectivityManager
            cm.registerDefaultNetworkCallback(object : ConnectivityManager.NetworkCallback() {
                override fun onAvailable(network: Network) = schedule(app)
                override fun onCapabilitiesChanged(network: Network, caps: NetworkCapabilities) =
                    schedule(app, caps)

                override fun onLost(network: Network) = schedule(app)
            })
        } catch (e: Exception) {
            Log.w(TAG, "the guard's listener did not register", e)
        }
        // The app open: the rules answer the network the phone stands on.
        schedule(app, force = true)
    }

    /**
     * Debounced evaluation. The network speaks often (a signal tick is a
     * capabilities event); only a change of the network itself — the
     * transport it rides, the Wi-Fi it joined — is worth the guard's ear.
     */
    private fun schedule(context: Context, caps: NetworkCapabilities? = null, force: Boolean = false) {
        val onWifi = caps?.hasTransport(NetworkCapabilities.TRANSPORT_WIFI) == true ||
            activeCaps(context)?.hasTransport(NetworkCapabilities.TRANSPORT_WIFI) == true
        val key = buildString {
            append(
                if (caps?.hasTransport(NetworkCapabilities.TRANSPORT_WIFI) == true ||
                    onWifi
                ) "w" else "c"
            )
            append(':')
            append(if (onWifi) currentSsid(context) ?: "" else "")
        }
        if (!force && key == lastKey) return
        lastKey = key
        pending?.let { main.removeCallbacks(it) }
        val run = Runnable { evaluate(context) }
        pending = run
        main.postDelayed(run, SETTLE_MS)
    }

    /** The rules, read against the network the phone stands on now. */
    fun evaluate(context: Context) {
        try {
            val app = context.applicationContext
            val caps = activeCaps(app)
            val onWifi = caps?.hasTransport(NetworkCapabilities.TRANSPORT_WIFI) == true
            val onCell = caps?.hasTransport(NetworkCapabilities.TRANSPORT_CELLULAR) == true
            val p = prefs(app)
            val ssid = if (onWifi) currentSsid(app) else null
            val trusted = ssid != null && ssid in trusted(app)

            // Home is home: a trusted network stands the tunnel down when
            // the rule says so — the traffic rides the plain Wi-Fi again.
            if (onWifi && trusted && p.getBoolean(LEAVE_TRUSTED, false) && CoreService.on) {
                CoreService.turnOff(app)
                return
            }

            // Connect where the rules say: a network the user did not mark
            // trusted, and the tunnel down. A hand turn-off holds the rules
            // back on this network for a while.
            val wants = (onWifi && p.getBoolean(ON_WIFI, false)) ||
                (onCell && p.getBoolean(ON_CELL, false))
            if (wants && !CoreService.on && !trusted && !suppressed(app, ssid)) {
                if (CoreService.usesVpn(app) && VpnService.prepare(app) != null) return
                CoreService.turnOn(app)
            }
        } catch (e: Exception) {
            // Android 12 and later refuse a foreground service from the
            // background; the next open or network change tries again.
            Log.w(TAG, "the guard's rule stood down", e)
        }
    }

    /** The hand turn-off's hold on this network, if it still stands. */
    private fun suppressed(context: Context, ssid: String?): Boolean {
        val p = prefs(context)
        val at = p.getLong(SUPPRESSED_AT, 0)
        if (at == 0L || System.currentTimeMillis() - at > SUPPRESS_MS) return false
        return p.getString(SUPPRESSED_SSID, "") == (ssid ?: "")
    }

    private fun activeCaps(context: Context): NetworkCapabilities? {
        return try {
            val cm = context.getSystemService(Context.CONNECTIVITY_SERVICE) as ConnectivityManager
            cm.getNetworkCapabilities(cm.activeNetwork)
        } catch (e: Exception) {
            null
        }
    }

    /**
     * The Wi-Fi's own name. Android hides it until the location permission
     * stands — the answer then is the system's "<unknown ssid>", which
     * reads as no name here, and the page carries the button that asks.
     * The Wi-Fi manager answers on every version (deprecated on the newer
     * ones, and still the one public door to the name).
     */
    fun currentSsid(context: Context): String? {
        val allowed = runCatching {
            context.checkSelfPermission(Manifest.permission.ACCESS_FINE_LOCATION) ==
                android.content.pm.PackageManager.PERMISSION_GRANTED
        }.getOrDefault(false)
        if (!allowed) return null
        return runCatching {
            @Suppress("DEPRECATION")
            val info = (context.applicationContext.getSystemService(Context.WIFI_SERVICE) as WifiManager)
                .connectionInfo ?: return null
            val s = info.ssid ?: return null
            if (s.isNotEmpty() && s != "<unknown ssid>") s.removeSurrounding("\"") else null
        }.getOrNull()
    }
}
