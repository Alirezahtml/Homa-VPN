import 'dart:io';

import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'package:qr_flutter/qr_flutter.dart';

import '../app_settings.dart';
import '../core/core_controller.dart';
import '../l10n/app_localizations.dart';
import 'ur_kit.dart';
import 'widgets.dart' show showToast;
import 'design_style.dart' show scriptSpacing;

/// The hotspot share page: this phone's tunnel opened to the devices on
/// its own hotspot.
///
/// The core's proxy listens on the loopback; one settings change opens it
/// on every interface while the share is on, and the page puts the
/// address in the user's hand: turn the hotspot on, connect the other
/// device, set its proxy to this address. The same listener answers the
/// SOCKS5 and the HTTP proxy, so a device without a manual-proxy row can
/// point a SOCKS app at it instead. The share off, the listener closes
/// back to the loopback and the proxy restarts.
///
/// The page keeps its eyes open now: the tunnel's state and the
/// hotspot's own interface answer live, the address is claimed only when
/// a hotspot interface carries one — the old page borrowed the Wi-Fi's
/// address and wore it as the hotspot's — and a QR carries the same
/// address to the other device's camera. Returning from the system's
/// tether page re-reads the world, as does the refresh tap.
class UrSharePage extends StatefulWidget {
  const UrSharePage({
    super.key,
    required this.core,
    required this.settings,
  });

  final CoreController core;
  final AppSettings settings;

  @override
  State<UrSharePage> createState() => _UrSharePageState();
}

class _UrSharePageState extends State<UrSharePage> with WidgetsBindingObserver {
  static const _channel = MethodChannel('app/android');

  // The greens: the live state's own dot, each with its day.
  static const _greenDay = Color(0xFF188518);
  static const _greenNight = Color(0xFF31D70B);
  // The amber the hints wear, the same on both modes (the page's own).
  static const _amber = Color(0xFFF5C242);
  static const _amberDay = Color(0xFFC77700);

  bool _busy = false;
  bool _on = false;
  int _port = 10810;
  bool _failed = false;
  String _address = '';
  bool _hotspotUp = false;
  bool _reading = false;

  Color get _green =>
      UrTokens.palette.isDay ? _greenDay : _greenNight;
  Color get _hintAmber =>
      UrTokens.palette.isDay ? _amberDay : _amber;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    widget.core.addListener(_coreChanged);
    _read();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    widget.core.removeListener(_coreChanged);
    super.dispose();
  }

  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    // Back from the system's tether page: the hotspot may have moved —
    // the read says so without another tap.
    if (state == AppLifecycleState.resumed) _read();
  }

  void _coreChanged() {
    if (mounted) setState(() {});
  }

  /// Reads the proxy's listen address out of the core's settings and the
  /// hotspot's own address off the interfaces. A core that is not
  /// answering leaves the page readable; the toggle only says what it
  /// could not.
  Future<void> _read() async {
    if (_reading) return;
    _reading = true;
    try {
      final config = await widget.core.call((api) => api.settings());
      final proxy = switch (config['proxy']) {
        final Map<String, Object?> p => p,
        _ => <String, Object?>{},
      };
      final listen = (proxy['listen'] as String?) ?? '127.0.0.1:$_port';
      final colon = listen.lastIndexOf(':');
      final p = colon < 0 ? null : int.tryParse(listen.substring(colon + 1));
      _port = p ?? 10810;
      _on = colon > 0 &&
          (listen.substring(0, colon) == '0.0.0.0' ||
              listen.substring(0, colon) == '::');
      _failed = false;
    } on Exception {
      // A core that is not answering is not an error text's business —
      // the page carries the words (and the read stays readable).
      _failed = true;
    }
    final (ip, up) = await _hotspotIp();
    if (!mounted) {
      _reading = false;
      return;
    }
    setState(() {
      _address = ip.isEmpty ? '' : '$ip:$_port';
      _hotspotUp = up;
      _reading = false;
    });
  }

  /// The address the other devices dial: the hotspot interface's own
  /// IPv4. The hotspot's state rides along — an interface whose name
  /// carries the access point's marks means the hotspot is up. No
  /// hotspot interface, no address: the page never borrows the Wi-Fi's
  /// or the mobile data's own and wears it as the hotspot's again.
  static Future<(String, bool)> _hotspotIp() async {
    try {
      String? hotspot;
      final list = await NetworkInterface.list(
        type: InternetAddressType.IPv4,
        includeLoopback: false,
      );
      for (final i in list) {
        if (i.addresses.isEmpty) continue;
        final n = i.name.toLowerCase();
        final isHotspot =
            n.startsWith('ap') || n.contains('softap') || n.startsWith('swlan');
        if (isHotspot) {
          hotspot ??= i.addresses.first.address;
        }
      }
      return (hotspot ?? '', hotspot != null);
    } on Exception {
      return ('', false);
    }
  }

  Future<void> _setShare(bool on) async {
    setState(() {
      _busy = true;
      _failed = false;
    });
    try {
      final config = await widget.core.call((api) => api.settings());
      final next = Map<String, Object?>.from(config);
      final proxy = Map<String, Object?>.from(switch (config['proxy']) {
        final Map<String, Object?> p => p,
        _ => <String, Object?>{},
      });
      proxy['listen'] = on ? '0.0.0.0:$_port' : '127.0.0.1:$_port';
      next['proxy'] = proxy;
      await widget.core.call((api) => api.saveSettings(next));
      await widget.core.call((api) => api.restartProxy());
      if (!mounted) return;
      setState(() => _on = on);
    } on Exception {
      if (!mounted) return;
      setState(() => _failed = true);
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _copy() {
    if (_address.isEmpty) return;
    Clipboard.setData(ClipboardData(text: _address));
    showToast(context, AppLocalizations.of(context).urShareCopied);
  }

  /// The SOCKS app's own form: the same address wearing its scheme, for
  /// the device whose proxy row asks for a full URI.
  void _copySocks() {
    if (_address.isEmpty) return;
    Clipboard.setData(ClipboardData(text: 'socks5://$_address'));
    showToast(context, AppLocalizations.of(context).urShareCopied);
  }

  /// The address through the system's own share sheet: to the other
  /// device over whatever carries notes between two phones. Where the
  /// sheet does not answer (a desktop, a refused start), the clipboard
  /// takes the address instead.
  Future<void> _send() async {
    if (_address.isEmpty) return;
    final l = AppLocalizations.of(context);
    final text = 'socks5://$_address';
    var sent = false;
    try {
      sent = await _channel.invokeMethod<bool>(
            'shareText',
            {'text': text, 'title': l.urShare},
          ) ==
          true;
    } on Exception {
      sent = false;
    }
    if (!sent) {
      await Clipboard.setData(ClipboardData(text: text));
      if (mounted) showToast(context, l.urShareCopied);
    }
  }

  Future<void> _openHotspotSettings() async {
    try {
      await _channel.invokeMethod<bool>('openTetherSettings');
    } on Exception {
      // No such handler (a desktop build) or the system refused: the
      // steps below still say where the row lives.
    }
  }

  /// One live state's row: the dot and its word.
  Widget _stateRow({
    required bool up,
    required Color upColor,
    required String label,
  }) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 11),
        child: Row(
          children: [
            Container(
              width: 8,
              height: 8,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: up ? upColor : UrTokens.faint,
                boxShadow: up
                    ? [
                        BoxShadow(
                          color: upColor.withValues(alpha: 0.45),
                          blurRadius: 6,
                        ),
                      ]
                    : null,
              ),
            ),
            const SizedBox(width: 10),
            Expanded(
              child: Text(
                label,
                style: TextStyle(fontSize: 13.5, color: UrTokens.ink),
              ),
            ),
          ],
        ),
      );

  Widget _hairline() =>
      Container(height: 1, color: UrTokens.border.withValues(alpha: 0.6));

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final vpnOn =
        widget.core.connected && (widget.core.status?.proxyOn ?? false);
    final hasAddress = _address.isNotEmpty;

    return Container(
      color: UrTokens.bg,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          // The title row: the page's own name and the refresh tap — the
          // read the page takes again without leaving.
          Row(
            children: [
              Expanded(child: Text(l.urShare, style: urTitleStyle(context))),
              UrPressable(
                onTap: _reading ? null : _read,
                child: SizedBox.square(
                  dimension: 40,
                  child: Icon(
                    Icons.refresh_rounded,
                    size: 20,
                    color: UrTokens.muted,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            l.urShareDesc,
            style: TextStyle(
              fontSize: 13.5,
              height: 1.5,
              color: UrTokens.muted,
            ),
          ),
          const SizedBox(height: 16),

          // The live states: the tunnel's and the hotspot's own, the two
          // doors this page stands between.
          UrEntrance(
            index: 1,
            child: Container(
              decoration: BoxDecoration(
                color: UrTokens.bgTinted,
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.symmetric(horizontal: 16),
              child: Column(
                children: [
                  _stateRow(
                    up: vpnOn,
                    upColor: _green,
                    label: vpnOn ? l.stateConnected : l.stateOff,
                  ),
                  _hairline(),
                  _stateRow(
                    up: _hotspotUp,
                    upColor: _green,
                    label: _hotspotUp ? l.urShareHotspotOn : l.urShareHotspotOff,
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          // The switch card: the share on and off, the state the core
          // carries.
          UrEntrance(
            index: 2,
            child: Container(
              decoration: BoxDecoration(
                color: UrTokens.bgTinted,
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.fromLTRB(16, 6, 16, 6),
              child: Row(
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          l.urShare,
                          style: TextStyle(fontSize: 14.5, color: UrTokens.ink),
                        ),
                        const SizedBox(height: 2),
                        Text(
                          _on ? l.urShareOn : l.urShareNeedsVpn,
                          style: TextStyle(
                            fontSize: 12,
                            color: UrTokens.muted,
                          ),
                        ),
                      ],
                    ),
                  ),
                  if (_busy)
                    SizedBox.square(
                      dimension: 20,
                      child: CircularProgressIndicator(
                        strokeWidth: 2.2,
                        color: UrTokens.blue,
                      ),
                    )
                  else
                    UrSwitch(
                      checked: _on,
                      onToggle: () => _setShare(!_on),
                    ),
                ],
              ),
            ),
          ),
          if (_failed) ...[
            const SizedBox(height: 10),
            Row(
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: vpnOn ? const Color(0xFFFF6C58) : _hintAmber,
                  ),
                ),
                const SizedBox(width: 8),
                Expanded(
                  child: Text(
                    // A core that is away is not a failure's own words —
                    // the walk that must stand first says its own.
                    vpnOn ? l.urShareFailed : l.urShareNeedsVpn,
                    style: TextStyle(
                      fontSize: 12.5,
                      height: 1.4,
                      color: vpnOn
                          ? (Theme.of(context).brightness == Brightness.dark
                              ? const Color(0xFFFF6C58)
                              : const Color(0xFFB3261E))
                          : UrTokens.muted,
                    ),
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 16),

          // The address: what the other device's proxy row carries, with
          // the port and the two protocols it answers. No hotspot
          // interface, no borrowed address — the dash stands instead.
          UrEntrance(
            index: 3,
            child: Container(
              decoration: BoxDecoration(
                color: UrTokens.bgTinted,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: _on && hasAddress
                      ? UrTokens.pink.withValues(alpha: 0.35)
                      : UrTokens.border,
                ),
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    children: [
                      Expanded(
                        child: Text(
                          l.urShareProxy,
                          style: TextStyle(
                            fontSize: 12,
                            fontWeight: FontWeight.w600,
                            letterSpacing: scriptSpacing(l.urShareProxy, 0.3),
                            color: UrTokens.muted,
                          ),
                        ),
                      ),
                      UrPressable(
                        onTap: _reading ? null : _read,
                        child: SizedBox.square(
                          dimension: 32,
                          child: Icon(
                            Icons.refresh_rounded,
                            size: 18,
                            color: UrTokens.muted,
                          ),
                        ),
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    hasAddress ? _address : '—',
                    style: TextStyle(
                      fontSize: 18,
                      fontWeight: FontWeight.w700,
                      color: hasAddress ? UrTokens.ink : UrTokens.muted,
                    ),
                  ),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      Text(
                        '${l.urSharePort}: $_port',
                        style: TextStyle(
                          fontSize: 12,
                          color: UrTokens.muted,
                        ),
                      ),
                      const SizedBox(width: 10),
                      Text(
                        'HTTP + SOCKS5',
                        style: TextStyle(
                          fontSize: 12,
                          color: UrTokens.faint,
                        ),
                      ),
                    ],
                  ),
                  if (!_hotspotUp) ...[
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: _amber,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            l.urShareNoAddress,
                            style: TextStyle(
                              fontSize: 12,
                              height: 1.4,
                              color: UrTokens.muted,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                  if (!vpnOn) ...[
                    const SizedBox(height: 10),
                    Row(
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            shape: BoxShape.circle,
                            color: _amber,
                          ),
                        ),
                        const SizedBox(width: 8),
                        Expanded(
                          child: Text(
                            l.urShareNeedsVpn,
                            style: TextStyle(
                              fontSize: 12,
                              height: 1.4,
                              color: UrTokens.muted,
                            ),
                          ),
                        ),
                      ],
                    ),
                  ],
                  const SizedBox(height: 12),
                  // The address's own walks: the plain copy, the SOCKS
                  // form for the apps that ask for a scheme, and the
                  // system's share sheet for the hop between the phones.
                  Row(
                    children: [
                      _actionButton(
                        icon: Icons.copy_rounded,
                        enabled: hasAddress,
                        onTap: _copy,
                      ),
                      const SizedBox(width: 10),
                      _actionButton(
                        icon: Icons.data_object_rounded,
                        enabled: hasAddress,
                        onTap: _copySocks,
                      ),
                      const SizedBox(width: 10),
                      _actionButton(
                        icon: Icons.share_rounded,
                        enabled: hasAddress,
                        onTap: _send,
                      ),
                    ],
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // The QR: the same address carried to the other device's
          // camera, so the walk stops before the typing.
          if (_on && hasAddress)
            UrEntrance(
              index: 4,
              child: Container(
                decoration: BoxDecoration(
                  color: UrTokens.bgTinted,
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(
                    color: UrTokens.pink.withValues(alpha: 0.35),
                  ),
                ),
                padding: const EdgeInsets.all(16),
                child: Column(
                  children: [
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: QrImageView(
                        data: 'socks5://$_address',
                        version: QrVersions.auto,
                        size: 168,
                        padding: EdgeInsets.zero,
                        backgroundColor: Colors.white,
                        errorCorrectionLevel: QrErrorCorrectLevel.M,
                        eyeStyle: const QrEyeStyle(
                          eyeShape: QrEyeShape.square,
                          color: Color(0xFF141414),
                        ),
                        dataModuleStyle: const QrDataModuleStyle(
                          dataModuleShape: QrDataModuleShape.square,
                          color: Color(0xFF141414),
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      l.urShareQr,
                      textAlign: TextAlign.center,
                      style: TextStyle(
                        fontSize: 12,
                        height: 1.4,
                        color: UrTokens.muted,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          if (_on && hasAddress) const SizedBox(height: 16),

          // The steps: the walk the other device takes, one row a line.
          UrEntrance(
            index: 5,
            child: Container(
              decoration: BoxDecoration(
                color: UrTokens.bgTinted,
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  for (final step in l.urShareSteps.split('\n'))
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 4),
                      child: Row(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Container(
                            width: 6,
                            height: 6,
                            margin: const EdgeInsets.only(top: 7),
                            decoration: BoxDecoration(
                              shape: BoxShape.circle,
                              color: UrTokens.muted.withValues(alpha: 0.45),
                            ),
                          ),
                          const SizedBox(width: 10),
                          Expanded(
                            child: Text(
                              step,
                              style: TextStyle(
                                fontSize: 13.5,
                                height: 1.6,
                                color: UrTokens.ink,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),

          // The hotspot's own settings, one tap away.
          UrEntrance(
            index: 6,
            child: UrPressable(
              onTap: _openHotspotSettings,
              child: Container(
                height: 48,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: UrTokens.faint),
                ),
                child: Text(
                  l.urShareOpenHotspot,
                  style: TextStyle(
                    fontSize: 16,
                    fontWeight: FontWeight.w600,
                    color: UrTokens.ink,
                  ),
                ),
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(
            l.urShareNote,
            style: TextStyle(
              fontSize: 12,
              height: 1.5,
              color: UrTokens.faint,
            ),
          ),
        ],
      ),
    );
  }

  /// One action's square: the icon on the page's own ground, dimmed when
  /// the address it would carry is not there yet.
  Widget _actionButton({
    required IconData icon,
    required bool enabled,
    required VoidCallback onTap,
  }) => Opacity(
        opacity: enabled ? 1 : 0.45,
        child: UrPressable(
          onTap: enabled ? onTap : null,
          child: Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              color: UrTokens.bg,
              borderRadius: BorderRadius.circular(10),
              border: Border.all(color: UrTokens.border),
            ),
            child: Icon(icon, size: 18, color: UrTokens.muted),
          ),
        ),
      );
}
