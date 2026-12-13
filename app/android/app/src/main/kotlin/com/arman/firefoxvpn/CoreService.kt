package com.arman.firefoxvpn

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
import android.content.Context
import android.content.Intent
import android.content.pm.ApplicationInfo
import android.content.pm.PackageManager
import android.content.pm.ServiceInfo
import android.graphics.BitmapFactory
import android.net.ConnectivityManager
import android.net.Network
import android.net.NetworkCapabilities
import android.net.NetworkRequest
import android.net.VpnService
import android.os.Build
import android.os.Handler
import android.os.Looper
import android.os.PowerManager
import android.util.Log
import android.widget.Toast
import java.io.File
import java.util.Locale
import java.util.concurrent.Executors
import java.util.concurrent.atomic.AtomicBoolean

/**
 * The Go core (core/mobile, built into libs/core.aar by gomobile) runs in
 * this process. While the UI is open it runs with the proxy off, so the
 * settings and the accounts work. Turned on (the app's button, the Quick
 * Settings tile), this service keeps the core running in the foreground.
 * In VPN mode it is also the phone's VPN: it runs hev-socks5-tunnel on the
 * VPN's TUN device (Tun2Socks), which sends every app's traffic to the core; the
 * app itself is left out of the VPN, so the core's own connections go straight
 * out. In proxy mode there is no VPN: only apps set up to use the local
 * proxy (127.0.0.1 and the proxy port) go through it. The notification's
 * Stop action turns it off.
 */
class CoreService : VpnService() {
    private val main = Handler(Looper.getMainLooper())

    override fun onCreate() {
        super.onCreate()
        CrashLog.install(this)
        // The channel's "a flag bitmap arrived" finds the live service
        // through this one reference.
        instance = this
    }

    /** The flag art of the country the notification shows changed: the
     * next poll rebuilds the card whatever else stayed the same. */
    private fun flagArtArrived() {
        shownCountry = null
        refreshNotification()
    }

    /** The country the notification shows; "" for "Connecting…", NO_NETWORK for none. */
    private var shownCountry: String? = null

    /** The local proxy the notification names (proxy mode); "" for none. */
    private var shownProxy = ""

    /** The speed the notification shows (the user's choice); "" for none. */
    private var shownSpeed = ""

    /** The last "the core gave up" retry of the kill switch (it backs off). */
    private var lastCoreRetry = 0L

    /** Android reported that no network is connected (no Wi-Fi, no mobile data). */
    @Volatile
    private var offline = false

    /** When this session's exit country became known: the notification's
     * chronometer (the connected time) runs from it. */
    @Volatile
    private var connectedAt = 0L

    /** onDestroy ran: a network callback still in flight must not post again. */
    @Volatile
    private var destroyed = false

    /**
     * Keeps the notification on the country the traffic leaves from, and
     * the routing region's apps among the bypassed ones (checkSuggested).
     */
    private val watchCountry = object : Runnable {
        override fun run() {
            if (destroyed) return
            // Turned off: the notification goes with the service. Posting it
            // now, between Android removing it and onDestroy, would leave it
            // behind with no service.
            if (!on) return
            // The kill switch: the phone never speaks behind the VPN's
            // back. A broken path keeps the VPN interface up — the traffic
            // is held, nothing leaks — while the app puts the path back.
            // Off, a broken connection ends the VPN as before.
            val kill = killSwitch(this@CoreService)
            val running = mobile.Mobile.running()
            val isOn = running && mobile.Mobile.isOn()
            val tunnelOk = isOn && !Tun2Socks.ended()
            if (!tunnelOk && kill) {
                when {
                    !running -> {
                        // The core died outright: it comes back, and the
                        // VPN holds the traffic until it connects.
                        Log.e(TAG, "the core stopped; the kill switch holds the VPN")
                        startCore(this@CoreService, on = true)
                        mobile.Mobile.setOn(true)
                        mobile.Mobile.connect()
                    }
                    !isOn -> {
                        // The core gave up its attempts: it tries again,
                        // quietly, at most every 30 s — the VPN holds.
                        if (System.currentTimeMillis() - lastCoreRetry >= CORE_RETRY_MS) {
                            lastCoreRetry = System.currentTimeMillis()
                            Log.w(TAG, "the connect was given up; the kill switch tries again")
                            mobile.Mobile.connect()
                        }
                    }
                    else -> {
                        // The tunnel died under a living core: it is
                        // rebuilt on the spot; until then nothing leaves.
                        Log.e(TAG, "the VPN's tunnel ended; the kill switch rebuilds it")
                        startTunnel()
                    }
                }
            } else if (!tunnelOk) {
                // No kill switch: a broken connection ends the VPN, and
                // the phone goes back to its own networks.
                when {
                    !running -> Log.e(TAG, "the core stopped; turning the VPN off")
                    !isOn -> Log.w(TAG, "the connect was given up; turning the VPN off")
                    else -> Log.e(TAG, "the VPN's tunnel ended; turning the VPN off")
                }
                turnOff(this@CoreService)
                return
            }
            val code = when {
                mobile.Mobile.connectPending() -> ""
                offline -> NO_NETWORK
                !tunnelOk && kill -> BLOCKED
                mobile.Mobile.running() -> mobile.Mobile.exitCountry()
                else -> ""
            }
            connected = on && code.length == 2
            if (connected && connectedAt == 0L) connectedAt = System.currentTimeMillis()
            ConnectWidget.updateAll(this@CoreService)
            // Proxy mode names the address apps connect to; the VPN needs none.
            val proxy = if (usesVpn(this@CoreService) || !mobile.Mobile.running()) "" else mobile.Mobile.proxyAddress()
            // The live notification (Android 16 and later) carries the
            // session's speed and duration; older Androids keep the user's
            // choice (showSpeed).
            val speed = when {
                offline || !mobile.Mobile.running() -> ""
                connected && Build.VERSION.SDK_INT >= Build.VERSION_CODES.BAKLAVA -> speedText(mobile.Mobile.speed())
                showSpeed(this@CoreService) -> speedText(mobile.Mobile.speed())
                else -> ""
            }
            if (code != shownCountry || proxy != shownProxy || speed != shownSpeed) {
                shownCountry = code
                shownProxy = proxy
                shownSpeed = speed
                // A notification that the framework refuses (an OEM's own
                // rule, a blocked channel) is logged, not fatal: the poll
                // carries the VPN's state, and the phone's traffic with it.
                try {
                    getSystemService(NotificationManager::class.java).notify(NOTIFICATION_ID, notification(code))
                } catch (e: Throwable) {
                    Log.w(TAG, "posting the notification failed", e)
                }
            }
            if (on && usesVpn(this@CoreService) && routingEnabled(this@CoreService) && appMode(this@CoreService) == MODE_EXCLUDE) {
                checkSuggested()
            }
            // The speed changes all the time: shown, it is read more often.
            main.postDelayed(this, if (showSpeed(this@CoreService)) SPEED_POLL_MS else COUNTRY_POLL_MS)
        }
    }

    private var networkCallback: ConnectivityManager.NetworkCallback? = null

    /**
     * Tells the core about the phone's network (apps may not read the route
     * table): lost, and back or another one, so the core reconnects to
     * Mozilla at once, and the app and the notification say at once when
     * there is none. The VPN follows it as its underlying network.
     *
     * The network watched is the best one that is not a VPN. This app's own
     * default network is no good for that on Android 12 and later: it can be
     * this VPN, whatever the app list says, and then a switch from Wi-Fi to
     * mobile data reached no one, the VPN stayed on the Wi-Fi that was gone,
     * and apps said "Waiting for network".
     */
    private fun watchNetwork() {
        if (networkCallback != null) return
        val callback = object : ConnectivityManager.NetworkCallback() {
            private var current: Network? = null
            private var lost = false

            override fun onAvailable(network: Network) {
                // This VPN's own network is no underlying one.
                val caps = getSystemService(ConnectivityManager::class.java).getNetworkCapabilities(network)
                if (caps?.hasTransport(NetworkCapabilities.TRANSPORT_VPN) == true) return
                // A "no network" report from an earlier run of the VPN is
                // taken back too, or the core would wait for a network.
                val changed = (current != null && current != network) || (current == null && lost) || reportedDown
                current = network
                lost = false
                setUnderlyingNetworks(arrayOf(network))
                if (changed) {
                    mobile.Mobile.networkChanged(true)
                    reportedDown = false
                }
                if (offline) {
                    offline = false
                    refreshNotification()
                }
            }

            override fun onLost(network: Network) {
                if (network != current) return // another one took over already
                current = null
                lost = true
                setUnderlyingNetworks(null)
                mobile.Mobile.networkChanged(false)
                reportedDown = true
                offline = true
                refreshNotification()
            }
        }
        try {
            val connectivity = getSystemService(ConnectivityManager::class.java)
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.S) {
                val request = NetworkRequest.Builder()
                    .addCapability(NetworkCapabilities.NET_CAPABILITY_INTERNET)
                    .addCapability(NetworkCapabilities.NET_CAPABILITY_NOT_VPN)
                    .build()
                connectivity.registerBestMatchingNetworkCallback(request, callback, main)
            } else {
                connectivity.registerDefaultNetworkCallback(callback)
            }
            networkCallback = callback
            // With no network at all the callback reports nothing: say so now.
            if (!hasNetwork(connectivity)) {
                mobile.Mobile.networkChanged(false)
                reportedDown = true
                offline = true
                refreshNotification()
            }
        } catch (e: Exception) {
            Log.w(TAG, "watching the network failed", e)
        }
    }

    /** Whether a network other than a VPN can reach the internet. */
    @Suppress("DEPRECATION") // allNetworks: the one way to list them all
    private fun hasNetwork(connectivity: ConnectivityManager): Boolean =
        connectivity.allNetworks.any { network ->
            val caps = connectivity.getNetworkCapabilities(network)
            caps != null &&
                caps.hasCapability(NetworkCapabilities.NET_CAPABILITY_INTERNET) &&
                !caps.hasTransport(NetworkCapabilities.TRANSPORT_VPN)
        }

    /** Shows the network state in the notification now, not at the next poll. */
    private fun refreshNotification() {
        if (destroyed) return
        main.removeCallbacks(watchCountry)
        main.post(watchCountry)
    }

    private fun stopWatchingNetwork() {
        val callback = networkCallback ?: return
        networkCallback = null
        try {
            getSystemService(ConnectivityManager::class.java).unregisterNetworkCallback(callback)
        } catch (e: Exception) {
            // Not registered.
        }
    }

    override fun onStartCommand(intent: Intent?, flags: Int, startId: Int): Int {
        if (intent?.action == ACTION_STOP) {
            turnOff(this)
            return START_NOT_STICKY
        }
        if (intent?.action == ACTION_RECONNECT) {
            // New settings: the apps left out of the VPN, or the mode.
            if (on) {
                if (usesVpn(this)) {
                    // With the kill switch a failed rebuild keeps the VPN
                    // up and dark; the poll tries again. Nothing leaks.
                    if (!startTunnel() && !killSwitch(this)) turnOff(this)
                } else {
                    stopTunnel()
                }
            }
            return START_STICKY
        }
        startInForeground()
        // Started by turnOn, or again by the system after it ended the
        // process: either way the VPN is on.
        startCore(this, on = true)
        // On already after the button (Connect, which a SetOn would cancel);
        // this turns it on after the system restarted the service.
        if (!mobile.Mobile.isOn()) {
            if (intent == null) {
                mobile.Mobile.setOn(true)
            } else {
                turnOff(this)
                return START_NOT_STICKY
            }
        }
        if (usesVpn(this) && !startTunnel()) {
            turnOff(this)
            return START_NOT_STICKY
        }
        on = true
        offline = reportedDown
        QuickTile.refresh(this)
        ConnectWidget.updateAll(this)
        main.removeCallbacks(watchCountry)
        main.post(watchCountry)
        watchNetwork()
        return START_STICKY
    }

    /** Another VPN took over, or the user ended this one in the settings. */
    override fun onRevoke() {
        CrashReport.note("Android revoked the VPN (another VPN, or the settings)")
        turnOff(this)
    }

    override fun onTrimMemory(level: Int) {
        CrashReport.noteTrim("the VPN service", level)
        super.onTrimMemory(level)
    }

    @Deprecated("Deprecated in Java")
    override fun onLowMemory() {
        CrashReport.note("Android is low on memory (the VPN service)")
        @Suppress("DEPRECATION")
        super.onLowMemory()
    }

    override fun onTaskRemoved(rootIntent: Intent?) {
        CrashReport.note("the app was removed from the recent apps")
        super.onTaskRemoved(rootIntent)
    }

    override fun onDestroy() {
        CrashReport.note("the VPN service ends")
        destroyed = true
        instance = null
        main.removeCallbacks(watchCountry)
        // A notification posted at the last moment goes too.
        getSystemService(NotificationManager::class.java).cancel(NOTIFICATION_ID)
        stopWatchingNetwork()
        stopTunnel()
        on = false
        connected = false
        QuickTile.refresh(this)
        ConnectWidget.updateAll(this)
        super.onDestroy()
    }

    /** Sets up the VPN interface and runs the tunnel to the core on its device. */
    private fun startTunnel(): Boolean {
        if (prepare(this) != null) {
            // No permission (revoked since): the app asks again.
            Log.w(TAG, "the VPN has no permission")
            return false
        }
        return try {
            // tun.mtu when the user set one, else the app's own.
            val mtu = mobile.Mobile.tunMTU().takeIf { it > 0 } ?: MTU
            val config = mobile.Mobile.tunConfig(mtu)
            val builder = Builder()
                .setSession(getString(R.string.app_name))
                .setMtu(mtu)
                .addAddress("172.19.0.1", 30)
                .addRoute("0.0.0.0", 0)
                // The tunnel answers DNS sent here (core/mobile), with
                // addresses that stand for names.
                .addDnsServer("172.19.0.2")
                .addAddress("fdfe:dcba:9876::1", 126)
                .addRoute("::", 0)
            applyApps(builder)
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) builder.setMetered(false)
            val tun = builder.establish() ?: return false
            if (!Tun2Socks.start(config, tun)) {
                Log.e(TAG, "the VPN's tunnel did not start")
                return false
            }
            tunnelUpAt = System.currentTimeMillis()
            true
        } catch (e: Throwable) { // An Error too: the native library may not load.
            Log.e(TAG, "the VPN did not start", e)
            Toast.makeText(this, e.message ?: e.toString(), Toast.LENGTH_LONG).show()
            false
        }
    }

    /**
     * Which apps use the VPN (Routing in the settings): only the chosen
     * ones (Proxy selected apps), or all but this app and the chosen ones
     * (Bypass selected apps). Apps no longer installed are skipped.
     */
    private fun applyApps(builder: Builder) {
        if (!routingEnabled(this)) {
            builder.addDisallowedApplication(packageName)
            return
        }
        fun each(packages: Set<String>, add: (String) -> Unit) {
            for (pkg in packages) {
                try {
                    add(pkg)
                } catch (e: PackageManager.NameNotFoundException) {
                    // Uninstalled since.
                }
            }
        }
        // Only the chosen apps that are still installed: with none, the
        // allow list would be empty, and Android would send every app, this
        // one included, into the VPN (a loop). Then it is as if none were
        // chosen. The Builder keeps what was added, so the count decides.
        if (appMode(this) == MODE_INCLUDE) {
            var added = 0
            each(appSet(this, ONLY) - packageName) {
                builder.addAllowedApplication(it)
                added++
            }
            if (added > 0) return
        }
        builder.addDisallowedApplication(packageName)
        each(appSet(this, BYPASS) - packageName) { builder.addDisallowedApplication(it) }
    }

    /** When the VPN interface last came up. */
    @Volatile
    private var tunnelUpAt = 0L

    /** A look at the region's apps runs in the background (checkSuggested). */
    private val suggesting = AtomicBoolean(false)

    /**
     * Keeps the region's apps up to date (suggest), off the UI's thread and
     * never while the VPN connects. The first time, before the user chose
     * any app, as soon as the region's list is there, and the VPN takes
     * them at once; after that every 3 days, once the VPN has run a while,
     * and the next connect takes the change: the running VPN is not cut.
     */
    private fun checkSuggested() {
        val first = !hasAppChoice(this)
        if (!first && (!suggestDue(this) || System.currentTimeMillis() - tunnelUpAt < SUGGEST_SETTLE_MS)) return
        if (!suggesting.compareAndSet(false, true)) return
        worker.execute {
            try {
                if (suggest(this) && first) {
                    main.post { if (on && !startTunnel()) turnOff(this) }
                }
            } finally {
                suggesting.set(false)
            }
        }
    }

    private fun startInForeground() {
        val manager = getSystemService(NotificationManager::class.java)
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            // No badge on the app icon: the notification is a state, not a
            // message (Samsung showed a "1"). A channel's badge setting is
            // fixed once created, so the old channel gives way to a new one.
            manager.deleteNotificationChannel(OLD_CHANNEL)
            manager.createNotificationChannel(
                NotificationChannel(CHANNEL, getString(R.string.notification_channel), NotificationManager.IMPORTANCE_LOW)
                    .apply { setShowBadge(false) },
            )
        }
        shownCountry = ""
        shownProxy = ""
        shownSpeed = ""
        // The card's own build is guarded inside (the new APIs are asked of
        // the framework first): a build that still fails falls back to the
        // plain one, for startForeground needs a notification either way.
        val notification = try {
            notification("")
        } catch (e: Throwable) {
            Log.w(TAG, "the notification fell back to the plain one", e)
            Notification.Builder(this, CHANNEL)
                .setSmallIcon(R.drawable.ic_stat_logo)
                .setContentTitle(getString(R.string.app_name))
                .setContentText(getString(R.string.notification_connecting))
                .setOngoing(true)
                .build()
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.UPSIDE_DOWN_CAKE) {
            startForeground(NOTIFICATION_ID, notification, ServiceInfo.FOREGROUND_SERVICE_TYPE_SPECIAL_USE)
        } else {
            startForeground(NOTIFICATION_ID, notification)
        }
    }

    /**
     * The VPN's notification: the flag and name (in the phone's language) of
     * the country [code] the traffic leaves from, or "Connecting…" while it
     * is unknown; a Stop action.
     *
     * The flag itself is the country's own SVG flag — the Flutter side
     * renders it as a rounded PNG and hands it over ([saveFlagBitmap]),
     * where it survives headless refreshes — shown as the card's large
     * icon with the name alone in the text. Without one (the first
     * connect before the app opened, an SVG this build does not carry)
     * the emoji stands in, as it always did. The user's toggle
     * ([notifFlag]) takes the flag off altogether.
     */
    private fun notification(code: String): Notification {
        val showFlag = notifFlag(this)
        val flagArt = if (showFlag && code.length == 2) flagBitmap(this, code) else null
        val state = when {
            code == NO_NETWORK -> getString(R.string.notification_no_network)
            code == BLOCKED -> getString(R.string.notification_blocked)
            code.length == 2 -> when {
                flagArt != null -> Locale.Builder().setRegion(code).build().displayCountry
                !showFlag -> Locale.Builder().setRegion(code).build().displayCountry
                else -> "${flag(code)}  ${Locale.Builder().setRegion(code).build().displayCountry}"
            }
            else -> getString(R.string.notification_connecting)
        }
        // The speed beside the place, on the line shown when collapsed; the
        // proxy address (proxy mode) also while connecting, so the user sees
        // it is the proxy, not the VPN.
        val first = if (shownSpeed.isEmpty()) state else "$state  ·  $shownSpeed"
        val text = if (shownProxy.isEmpty()) first else "$first\n${getString(R.string.notification_proxy, shownProxy)}"
        val open = PendingIntent.getActivity(
            this, 0, Intent(this, MainActivity::class.java).addFlags(Intent.FLAG_ACTIVITY_SINGLE_TOP),
            PendingIntent.FLAG_IMMUTABLE,
        )
        val stop = PendingIntent.getService(
            this, 1, Intent(this, CoreService::class.java).setAction(ACTION_STOP),
            PendingIntent.FLAG_IMMUTABLE,
        )
        val builder = if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
            Notification.Builder(this, CHANNEL)
        } else {
            @Suppress("DEPRECATION")
            Notification.Builder(this)
        }
        // The connected time runs in the notification by itself.
        if (connected && connectedAt > 0) {
            builder.setUsesChronometer(true).setWhen(connectedAt)
        }
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.BAKLAVA) {
            // A Live Update: the system may promote it to the space above
            // the shade, where the duration and the speed keep running.
            builder
                .setCategory(Notification.CATEGORY_PROGRESS)
                // The Live Update request itself, as the reference
                // implementation does: the system may promote the card
                // above the shade while the VPN runs. The builder method
                // arrived in API 36.1; at compileSdk 36 the request goes
                // through the extra its own compat helper sets.
                .addExtras(
                    android.os.Bundle().apply {
                        putBoolean("android.requestPromotedOngoing", true)
                    },
                )
            // The short critical text arrived with API 36.1, beside the
            // promoted-ongoing builder: a phone still on Android 16.0
            // (API 36) has no such method, and asking it ends the whole
            // process — the crash behind "keeps stopping" on the phones
            // that got Android 16 before its first minor update. The
            // method is asked of the framework and taken only when it
            // answers; the card works without it.
            try {
                builder.setShortCriticalText(state)
            } catch (e: NoSuchMethodError) {
                // Android 16.0: the method comes with the next update.
            }
            if (code.isEmpty() && !offline) {
                try {
                    builder.setStyle(
                        Notification.ProgressStyle()
                            .setProgressSegments(
                                listOf(
                                    Notification.ProgressStyle.Segment(1).setColor(0xFF5B5BD6.toInt()),
                                ),
                            )
                            .setProgressIndeterminate(true),
                    )
                } catch (e: Throwable) {
                    // A framework that answers none of the new styles: the
                    // plain card carries on. The service must not die of
                    // its notification.
                    Log.w(TAG, "the notification's progress style is not available", e)
                    builder.setStyle(Notification.BigTextStyle().bigText(text))
                }
            } else {
                builder.setStyle(Notification.BigTextStyle().bigText(text))
            }
        } else {
            builder.setStyle(Notification.BigTextStyle().bigText(text))
        }
        return builder
            .setSmallIcon(R.drawable.ic_stat_logo)
            // The official brand tile beside the text — or, when the
            // country's own SVG flag arrived, the flag itself.
            .setLargeIcon(flagArt ?: BitmapFactory.decodeResource(resources, R.mipmap.ic_launcher))
            .setContentTitle(getString(R.string.app_name))
            .setContentText(text)
            .setContentIntent(open)
            .setOngoing(true)
            .setOnlyAlertOnce(true)
            .addAction(Notification.Action.Builder(null, getString(R.string.notification_stop), stop).build())
            .build()
    }

    companion object {
        const val ACTION_STOP = "com.arman.firefoxvpn.STOP"
        private const val ACTION_RECONNECT = "com.arman.firefoxvpn.RECONNECT"
        private const val PREFS = "vpn"
        private const val MODE = "app_mode"
        const val MODE_EXCLUDE = "exclude"
        const val MODE_INCLUDE = "include"

        private const val CONNECTION = "connection_mode"

        /** The whole phone goes through the VPN. */
        const val MODE_VPN = "vpn"

        /** No VPN: only apps set up to use the local proxy. */
        const val MODE_PROXY = "proxy"

        private const val NO_NETWORK = "-"

        /** The kill switch holds the VPN: the traffic is stopped, not leaked. */
        private const val BLOCKED = "+"

        private const val SHOW_SPEED = "show_speed"

        /** Whether the notification shows the speed (off unless chosen). */
        fun showSpeed(context: Context) = prefs(context).getBoolean(SHOW_SPEED, false)

        fun setShowSpeed(context: Context, on: Boolean) {
            prefs(context).edit().putBoolean(SHOW_SPEED, on).apply()
        }

        /** Whether the notification shows the country's flag (on unless
         * turned off): the SVG flag as the card's art, the emoji without
         * one, nothing at all when off. */
        private const val NOTIF_FLAG = "notif_flag"

        fun notifFlag(context: Context) = prefs(context).getBoolean(NOTIF_FLAG, true)

        fun setNotifFlag(context: Context, on: Boolean) {
            prefs(context).edit().putBoolean(NOTIF_FLAG, on).apply()
        }

        /** The running service, for the flag art's arrivals. */
        @Volatile
        private var instance: CoreService? = null

        /** Asks the running service to rebuild its notification now — the
         * flag's toggle changed, or its art arrived. Safe from any thread:
         * the rebuild itself runs on the service's main thread. */
        fun poke() {
            instance?.let { s -> s.main.post { s.flagArtArrived() } }
        }

        /** The flag PNG last decoded, kept so the speed's own refreshes
         * do not read the file again every time. */
        @Volatile
        private var cachedFlagCode: String? = null

        @Volatile
        private var cachedFlag: android.graphics.Bitmap? = null

        /** Keeps a flag's rounded PNG (the Flutter side rendered its SVG)
         * for the notification, in the app's own files: a headless
         * service reads it there, without the UI's help. */
        fun saveFlagBitmap(context: Context, code: String, bytes: ByteArray) {
            if (code.length != 2 || bytes.isEmpty()) return
            try {
                val dir = File(context.filesDir, "flags").apply { mkdirs() }
                File(dir, "${code.lowercase()}.png").writeBytes(bytes)
                cachedFlagCode = null
                poke()
            } catch (e: Exception) {
                Log.w(TAG, "saving the flag's art failed", e)
            }
        }

        /** The flag's PNG for [code], or null when none arrived yet. */
        fun flagBitmap(context: Context, code: String): android.graphics.Bitmap? {
            if (cachedFlagCode == code) return cachedFlag
            val file = File(File(context.filesDir, "flags"), "${code.lowercase()}.png")
            val bitmap = if (file.isFile) runCatching {
                BitmapFactory.decodeFile(file.absolutePath)
            }.getOrNull() else null
            cachedFlagCode = code
            cachedFlag = bitmap
            return bitmap
        }

        /** Whether the phone connects by itself after it starts (the
         * BootReceiver): the VPN permission must already be granted. */
        private const val AUTO_CONNECT_BOOT = "auto_connect_boot"

        fun autoConnectOnBoot(context: Context) =
            prefs(context).getBoolean(AUTO_CONNECT_BOOT, false)

        fun setAutoConnectOnBoot(context: Context, on: Boolean) {
            prefs(context).edit().putBoolean(AUTO_CONNECT_BOOT, on).apply()
        }

        /** The pause's deadline, in epoch milliseconds (the app's own hold:
         * the tunnel hangs up for the window the user picked and comes
         * back when it ends). The boot's own connect reads it, so a paused
         * phone does not reconnect because it restarted; 0 is no pause. */
        private const val PAUSE_UNTIL = "pause_until"

        fun pauseUntilMs(context: Context): Long =
            prefs(context).getLong(PAUSE_UNTIL, 0L)

        fun setPauseUntil(context: Context, untilMs: Long?) {
            prefs(context).edit().putLong(PAUSE_UNTIL, untilMs ?: 0L).apply()
        }

        /** The kill switch: a broken path keeps the VPN up — the traffic is
         * held, nothing leaks — while the app puts the path back. */
        private const val KILL_SWITCH = "kill_switch"

        /** How often the kill switch re-asks a core that gave up. */
        private const val CORE_RETRY_MS = 30_000L

        fun killSwitch(context: Context) = prefs(context).getBoolean(KILL_SWITCH, true)

        fun setKillSwitch(context: Context, on: Boolean) {
            prefs(context).edit().putBoolean(KILL_SWITCH, on).apply()
        }

        /** "↓ 1.2 MB/s  ↑ 35 KB/s" from the core's "down,up" in bytes per second. */
        fun speedText(downUp: String): String {
            val parts = downUp.split(",")
            val down = parts.getOrNull(0)?.toLongOrNull() ?: 0
            val up = parts.getOrNull(1)?.toLongOrNull() ?: 0
            return "↓ ${rate(down)}  ↑ ${rate(up)}"
        }

        private fun rate(bytes: Long): String = when {
            bytes >= 1024 * 1024 -> String.format(Locale.US, "%.1f MB/s", bytes / 1048576.0)
            bytes >= 1024 -> "${bytes / 1024} KB/s"
            else -> "$bytes B/s"
        }

        fun connectionMode(context: Context): String =
            prefs(context).getString(CONNECTION, MODE_VPN) ?: MODE_VPN

        fun usesVpn(context: Context) = connectionMode(context) != MODE_PROXY

        /** Keeps the mode; a running service switches to it at once. */
        fun setConnectionMode(context: Context, mode: String) {
            prefs(context).edit().putString(CONNECTION, if (mode == MODE_PROXY) MODE_PROXY else MODE_VPN).apply()
            reconnect(context)
        }

        /** Apps left out of the VPN, by the user. */
        const val BYPASS = "bypass_apps"

        /** In MODE_INCLUDE, the only apps that use the VPN. */
        const val ONLY = "only_apps"

        /** The routing region's apps the user unchecked: never added again by themselves. */
        const val DECLINED = "declined_apps"

        /** When suggest last looked at the installed apps. */
        private const val SUGGESTED_AT = "suggested_at"

        /** How often suggest looks for newly installed apps of the region's list. */
        private const val SUGGEST_EVERY_MS = 3L * 24 * 60 * 60 * 1000

        /** How long the VPN runs before a later look (checkSuggested). */
        private const val SUGGEST_SETTLE_MS = 2L * 60 * 1000

        /** Where the looks at the installed apps run. */
        private val worker = Executors.newSingleThreadExecutor()

        /** The user has a choice of bypassed apps (or the first look made one). */
        fun hasAppChoice(context: Context) = prefs(context).contains(BYPASS)

        /** suggest would look now. */
        fun suggestDue(context: Context) =
            System.currentTimeMillis() - prefs(context).getLong(SUGGESTED_AT, 0) >= SUGGEST_EVERY_MS

        private fun prefs(context: Context) = context.getSharedPreferences(PREFS, Context.MODE_PRIVATE)

        fun appMode(context: Context): String = prefs(context).getString(MODE, MODE_EXCLUDE) ?: MODE_EXCLUDE

        fun appSet(context: Context, key: String): Set<String> = prefs(context).getStringSet(key, emptySet()) ?: emptySet()

        const val ROUTING_ENABLED = "routing_enabled"

        fun routingEnabled(context: Context): Boolean {
            val p = prefs(context)
            if (p.contains(ROUTING_ENABLED)) {
                return p.getBoolean(ROUTING_ENABLED, false)
            }
            return p.getString(MODE, MODE_EXCLUDE) == MODE_INCLUDE ||
                    (p.getStringSet(BYPASS, emptySet())?.isNotEmpty() == true)
        }

        /**
         * The phone's own settings for the log, beside the core's settings
         * line: VPN or proxy alone, which apps the VPN takes (counts, no
         * names), and whether Android may stop the app to save battery.
         */
        fun noteSettings(context: Context) {
            try {
                val apps = when {
                    !routingEnabled(context) -> "all"
                    appMode(context) == MODE_INCLUDE -> "only(${appSet(context, ONLY).size})"
                    else -> "bypass(${appSet(context, BYPASS).size})"
                }
                val power = context.getSystemService(PowerManager::class.java)
                val battery = if (power?.isIgnoringBatteryOptimizations(context.packageName) == true) "unrestricted" else "optimized"
                CrashReport.note("settings mode=${connectionMode(context)} apps=$apps battery=$battery")
            } catch (_: Throwable) {
            }
        }

        // Which seat the phone's apps bar lights while the routing stands
        // on: "selected" (the chosen apps) or "app" (one chosen app). The
        // tunnel behaves the same — the include list carries both — the
        // word only says which picker the bar opens.
        const val APP_MODE_BAR = "app_mode_bar"

        fun appBarMode(context: Context): String =
            prefs(context).getString(APP_MODE_BAR, "selected") ?: "selected"

        fun setAppBarMode(context: Context, mode: String) {
            prefs(context).edit().putString(APP_MODE_BAR, mode).apply()
        }

        fun setRoutingEnabled(context: Context, on: Boolean) {
            val p = prefs(context)
            if (p.contains(ROUTING_ENABLED) && p.getBoolean(ROUTING_ENABLED, false) == on) return
            p.edit().putBoolean(ROUTING_ENABLED, on).apply()
            reconnect(context)
        }

        /** Keeps the app choice: the mode and the sets. */
        fun setAppRouting(context: Context, mode: String, sets: Map<String, Set<String>>) {
            val edit = prefs(context).edit().putString(MODE, mode)
            for ((key, packages) in sets) edit.putStringSet(key, packages)
            edit.apply()
        }

        /**
         * Keeps the routing region's suggested apps (core/routing) among the
         * bypassed ones: those installed are added, unless the user
         * unchecked them (DECLINED), and those no longer installed leave the
         * list. It looks at most every 3 days, unless [force] (the routing
         * page opens). Reports whether the bypassed apps changed.
         */
        fun suggest(context: Context, force: Boolean = false): Boolean {
            val p = prefs(context)
            val now = System.currentTimeMillis()
            if (!force && now - p.getLong(SUGGESTED_AT, 0) < SUGGEST_EVERY_MS) return false
            val region = regionAppList().toSet()
            // The list comes with the core: look again once it is there.
            if (region.isEmpty()) return false
            val installed = installedPackages(context)
            val before = appSet(context, BYPASS)
            var declined = appSet(context, DECLINED)
            if (!p.contains(SUGGESTED_AT) && p.contains(BYPASS)) {
                // From a version that suggested the whole list once: what
                // the user unchecked then stays out.
                declined = declined + (region intersect installed) - before
            }
            val after = before - (region - installed) + ((region intersect installed) - declined)
            p.edit()
                .putStringSet(BYPASS, after)
                .putStringSet(DECLINED, declined)
                .putLong(SUGGESTED_AT, now)
                .apply()
            return after != before
        }

        /** The packages installed on the phone. */
        private fun installedPackages(context: Context): Set<String> {
            @Suppress("DEPRECATION")
            return context.packageManager.getInstalledApplications(0).map { it.packageName }.toSet()
        }

        /** The routing region's suggested apps (core/routing). */
        fun regionAppList(): List<String> =
            if (mobile.Mobile.running()) mobile.Mobile.directApps().lines().filter { it.isNotBlank() } else emptyList()

        /** Sets the VPN interface up again, if on, with the current settings. */
        fun reconnect(context: Context) {
            if (!on) return
            context.startService(Intent(context, CoreService::class.java).setAction(ACTION_RECONNECT))
        }
        private const val CHANNEL = "status"
        private const val OLD_CHANNEL = "core"
        private const val NOTIFICATION_ID = 1
        private const val TAG = "CoreService"

        private const val COUNTRY_POLL_MS = 3000L
        private const val SPEED_POLL_MS = 2000L

        /** A country's flag emoji: its code in regional indicator letters. */
        fun flag(code: String): String =
            code.uppercase().filter { it in 'A'..'Z' }
                .map { String(Character.toChars(0x1F1E6 + (it - 'A'))) }
                .joinToString("")

        /**
         * The VPN interface's MTU, which the tunnel gets too. The line's
         * own 1500, not an oversized one: the packets cross no wire here,
         * but the network outside does — an interface speaking 8500 let
         * the phone hand the tunnel packets bigger than the path could
         * carry, so every big transfer arrived as fragments and re-sent
         * pieces: downloads crawled, calls broke up, mobile data first.
         * 1500 keeps the interface at the path's own size (the desktop's
         * TUN keeps its own large one; its line is not the phone's). A
         * tun.mtu the user set still overrides this.
         */
        private const val MTU = 1500

        /** The core was last told that no network is connected. */
        @Volatile
        private var reportedDown = false

        /** The VPN is on: the service runs. */
        @Volatile
        var on = false
            private set

        /**
         * On and through: the exit country is known (the notification shows
         * it). On but not [connected] is "Connecting…", for the widget.
         */
        @Volatile
        var connected = false
            private set

        /** The core's data folder: accounts, settings, logs, the local token. */
        fun dataDir(context: Context): File = File(context.filesDir, "core")

        /**
         * Turns the proxy on, and in VPN mode the VPN. For the VPN the user
         * must have given the permission ([VpnService.prepare] returns
         * null). It throws when Android does
         * not let the service start now (from the background on Android 12
         * and later).
         */
        fun turnOn(context: Context) {
            val intent = Intent(context, CoreService::class.java)
            if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.O) {
                context.startForegroundService(intent)
            } else {
                context.startService(intent)
            }
            startCore(context, on = true)
            // The core owns the connection and any retries.
            mobile.Mobile.connect()
            on = true
            connected = false
            QuickTile.refresh(context)
            ConnectWidget.updateAll(context)
        }

        /** Ends the VPN's tunnel and its device, and the core's side of it. */
        private fun stopTunnel() {
            Tun2Socks.stop()
            mobile.Mobile.stopTun()
        }

        /** Turns the VPN and the proxy off; the core keeps its API. */
        fun turnOff(context: Context) {
            stopTunnel()
            if (mobile.Mobile.running()) mobile.Mobile.setOn(false)
            on = false
            connected = false
            context.stopService(Intent(context, CoreService::class.java))
            QuickTile.refresh(context)
            ConnectWidget.updateAll(context)
        }

        /** Starts the core, with the proxy [on] or off, if it does not run. */
        @Synchronized
        fun startCore(context: Context, on: Boolean): String? {
            CrashReport.install(context)
            if (mobile.Mobile.running()) return null
            CrashReport.collectExits(context)
            CrashReport.collectLog(context)
            if ((context.applicationInfo.flags and ApplicationInfo.FLAG_DEBUGGABLE) != 0) {
                importFromComputer(context)
            } else {
                // Shared storage is writable by other apps on older Android:
                // a release build never takes data from there.
                File(context.getExternalFilesDir(null), "import").takeIf { it.exists() }?.deleteRecursively()
            }
            return try {
                // The phone's time zone: Go keeps UTC on Android, and a day
                // of data usage would start at UTC midnight.
                java.util.TimeZone.getDefault().let {
                    mobile.Mobile.setTimeZone(it.id, it.getOffset(System.currentTimeMillis()) / 1000)
                }
                // The WARP engine ships as libaether.so, an executable the
                // core runs (internal/warp); Android unpacks it here.
                mobile.Mobile.setWarpEngine(
                    File(context.applicationInfo.nativeLibraryDir, "libaether.so").absolutePath,
                )
                mobile.Mobile.start(dataDir(context).absolutePath, on)
                CrashReport.noteDevice(context)
                noteSettings(context)
                null
            } catch (e: Exception) {
                Log.e(TAG, "the core did not start", e)
                e.message ?: e.javaClass.simpleName
            }
        }

        /**
         * Takes a data folder copied from the computer (adb push to the
         * app's external files dir, `import/`): the accounts and the core's
         * settings, so the phone needs no new sign-in. A development aid in
         * debug builds only, until the app has its own export and import;
         * the copy is deleted.
         */
        private fun importFromComputer(context: Context) {
            val source = File(context.getExternalFilesDir(null), "import")
            if (!source.isDirectory) return
            val target = dataDir(context).apply { mkdirs() }
            try {
                for (name in listOf("config.json", "state.json", "selection.json")) {
                    val file = File(source, name)
                    if (file.isFile) file.copyTo(File(target, name), overwrite = true)
                }
                File(source, "accounts").takeIf { it.isDirectory }
                    ?.copyRecursively(File(target, "accounts"), overwrite = true)
                Log.i(TAG, "imported the data copied from the computer")
            } catch (e: Exception) {
                Log.e(TAG, "the import failed", e)
            } finally {
                source.deleteRecursively()
            }
        }

        @Synchronized
        fun stopCore() {
            Tun2Socks.stop()
            if (mobile.Mobile.running()) mobile.Mobile.stop()
        }
    }
}
