import 'package:material_ui/material_ui.dart';

import '../core/core_controller.dart';
import '../core/android_core.dart';
import '../app_settings.dart';
import '../l10n/app_localizations.dart';
import 'ur_kit.dart';
import 'design_style.dart' show scriptSpacing;

/// The Wi-Fi guard: the phone's own networks answering the tunnel's
/// rules.
///
/// The engine lives on the Android side (WifiGuard.kt) and carries its
/// own switches: connect when the phone joins a Wi-Fi that is not
/// trusted, connect when it falls back to mobile data, and stand down on
/// the networks the user marked trusted. This page is the rules' desk:
/// it reads the whole state in one map — the network the phone stands
/// on, the tunnel's state, the rules, the trusted names — and writes
/// through the same channel. The name of a Wi-Fi is Android's to give;
/// without the location permission the system hides it, and the page
/// carries the ask.
class UrWifiGuardPage extends StatefulWidget {
  const UrWifiGuardPage({
    super.key,
    required this.core,
    required this.settings,
  });

  final CoreController core;
  final AppSettings settings;

  @override
  State<UrWifiGuardPage> createState() => _UrWifiGuardPageState();
}

class _UrWifiGuardPageState extends State<UrWifiGuardPage>
    with WidgetsBindingObserver {
  Map<String, Object?>? _state;
  String? _error;
  bool _asking = false;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _read();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// The phone's networks move while the page stands away; the resume
  /// reads the state again.
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _read();
  }

  Future<void> _read() async {
    try {
      final state = await AndroidCore.wifiGuardState();
      if (!mounted) return;
      setState(() {
        _state = state;
        _error = null;
      });
    } on Exception catch (e) {
      if (!mounted) return;
      setState(() => _error = e.toString());
    }
  }

  Future<void> _writeRule() async {
    final s = _state;
    if (s == null) return;
    try {
      await AndroidCore.setWifiGuardRules(
        connectOnWifi: s['connectOnWifi'] == true,
        connectOnCellular: s['connectOnCellular'] == true,
        leaveTrusted: s['leaveTrusted'] == true,
      );
      await _read();
    } on Exception catch (e) {
      if (!mounted) return;
      setState(() => _error = e.toString());
    }
  }

  Future<void> _toggle(String key) async {
    final s = _state;
    if (s == null) return;
    setState(() {
      _state = {...s, key: !(s[key] == true)};
    });
    await _writeRule();
  }

  Future<void> _trust(String ssid) async {
    try {
      await AndroidCore.addTrustedNetwork(ssid);
      await _read();
    } on Exception catch (e) {
      if (!mounted) return;
      setState(() => _error = e.toString());
    }
  }

  Future<void> _forget(String ssid) async {
    try {
      await AndroidCore.removeTrustedNetwork(ssid);
      await _read();
    } on Exception catch (e) {
      if (!mounted) return;
      setState(() => _error = e.toString());
    }
  }

  /// The location permission: the door to the Wi-Fi's own name. The
  /// answer (granted or not) refreshes the state either way — Android
  /// tells the page when the ask returns.
  Future<void> _askLocation() async {
    setState(() => _asking = true);
    try {
      await AndroidCore.requestLocationPermission();
      await _read();
    } on Exception catch (e) {
      if (!mounted) return;
      setState(() => _error = e.toString());
    } finally {
      if (mounted) setState(() => _asking = false);
    }
  }

  /// What the rules do on the network the phone stands on now — the one
  /// line the state card answers with.
  String _willText(AppLocalizations l) {
    final s = _state;
    if (s == null) return '';
    final onWifi = s['onWifi'] == true;
    final onCell = s['onCell'] == true;
    final tunnel = s['tunnel'] == true;
    final trusted = s['isTrusted'] == true;
    if (onWifi && trusted) {
      return s['leaveTrusted'] == true
          ? (tunnel ? l.urWifiGuardLeaving : l.urWifiGuardStaysOff)
          : l.urWifiGuardIdle;
    }
    final connect = (onWifi && s['connectOnWifi'] == true) ||
        (onCell && s['connectOnCellular'] == true);
    if (connect && !tunnel) return l.urWifiGuardWillConnect;
    if (connect && tunnel) return l.urWifiGuardOn;
    return l.urWifiGuardIdle;
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final s = _state;
    final onWifi = s?['onWifi'] == true;
    final onCell = s?['onCell'] == true;
    final tunnel = s?['tunnel'] == true;
    final ssid = s?['ssid'] as String?;
    final trusted = s?['trusted'] as List<Object?>? ?? const [];
    final locationAllowed = s?['locationAllowed'] == true;
    final locationServices = s?['locationServices'] != false;

    final networkName = onWifi
        ? (ssid ?? l.urWifiGuardHidden)
        : onCell
            ? l.urWifiGuardNetCell
            : l.urWifiGuardHidden;

    return Container(
      color: UrTokens.bg,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 32),
        children: [
          Text(l.urWifiGuard, style: urTitleStyle(context)),
          const SizedBox(height: 8),
          Text(
            l.urWifiGuardDesc,
            style:  TextStyle(
                fontSize: 13.5, height: 1.5, color: UrTokens.muted),
          ),
          const SizedBox(height: 20),

          // The network now: the name, the tunnel's own chip, and the one
          // line the rules answer with.
          UrEntrance(
            index: 1,
            child: Container(
              decoration: BoxDecoration(
                color: UrTokens.bgTinted,
                borderRadius: BorderRadius.circular(12),
                border: Border.all(
                  color: tunnel
                      ? UrTokens.pink.withValues(alpha: 0.35)
                      : UrTokens.border,
                ),
              ),
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l.urWifiGuardNow,
                    style: TextStyle(
                      fontSize: 12,
                      fontWeight: FontWeight.w600,
                      letterSpacing: scriptSpacing(l.urWifiGuardNow, 0.3),
                      color: UrTokens.muted,
                    ),
                  ),
                  const SizedBox(height: 10),
                  Row(
                    children: [
                      Icon(
                        onWifi
                            ? Icons.wifi_rounded
                            : onCell
                                ? Icons.signal_cellular_alt_rounded
                                : Icons.wifi_off_rounded,
                        size: 20,
                        color: UrTokens.pink,
                      ),
                      const SizedBox(width: 12),
                      Expanded(
                        child: Text(
                          networkName,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: TextStyle(
                            fontSize: 16,
                            fontWeight: FontWeight.w700,
                            color: ssid == null && onWifi
                                ? UrTokens.muted
                                : UrTokens.ink,
                          ),
                        ),
                      ),
                      const SizedBox(width: 8),
                      _chip(
                        label: tunnel
                            ? l.urWifiGuardTunnelOn
                            : l.urWifiGuardTunnelOff,
                        color: tunnel
                            ? const Color(0xFF3ECF6F)
                            : UrTokens.muted,
                      ),
                    ],
                  ),
                  const SizedBox(height: 10),
                  Text(
                    _willText(l),
                    style: TextStyle(
                        fontSize: 12.5, height: 1.45, color: UrTokens.muted),
                  ),
                ],
              ),
            ),
          ),
          if (_error != null) ...[
            const SizedBox(height: 10),
            Text(
              _error!,
              style: TextStyle(
                fontSize: 12.5,
                height: 1.4,
                // the trouble's red, one shade deeper on the paper so it
                // keeps its read on the light
                color: Theme.of(context).brightness == Brightness.dark
                    ? const Color(0xFFFF6C58)
                    : const Color(0xFFB3261E),
              ),
            ),
          ],
          const SizedBox(height: 20),

          // The rules: the three switches the engine reads.
          UrEntrance(
            index: 2,
            child: Container(
              decoration: BoxDecoration(
                color: UrTokens.bgTinted,
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.fromLTRB(16, 6, 16, 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Text(
                      l.urWifiGuardRules,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        letterSpacing: scriptSpacing(l.urWifiGuardRules, 0.3),
                        color: UrTokens.muted,
                      ),
                    ),
                  ),
                  _ruleRow(
                    title: l.urWifiRuleWifi,
                    subtitle: l.urWifiRuleWifiHint,
                    value: s?['connectOnWifi'] == true,
                    onChanged: (_) => _toggle('connectOnWifi'),
                  ),
                  _hairline(),
                  _ruleRow(
                    title: l.urWifiRuleCell,
                    subtitle: l.urWifiRuleCellHint,
                    value: s?['connectOnCellular'] == true,
                    onChanged: (_) => _toggle('connectOnCellular'),
                  ),
                  _hairline(),
                  _ruleRow(
                    title: l.urWifiRuleLeave,
                    subtitle: l.urWifiRuleLeaveHint,
                    value: s?['leaveTrusted'] == true,
                    onChanged: (_) => _toggle('leaveTrusted'),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),

          // The trusted networks: the names the rules keep out of, the
          // current one first in line. The name is Android's to give: the
          // ask stands where the permission has not.
          UrEntrance(
            index: 3,
            child: Container(
              decoration: BoxDecoration(
                color: UrTokens.bgTinted,
                borderRadius: BorderRadius.circular(12),
              ),
              padding: const EdgeInsets.fromLTRB(16, 6, 16, 6),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Padding(
                    padding: const EdgeInsets.only(top: 10),
                    child: Text(
                      l.urWifiGuardTrusted,
                      style: TextStyle(
                        fontSize: 13,
                        fontWeight: FontWeight.w600,
                        letterSpacing: scriptSpacing(l.urWifiGuardTrusted, 0.3),
                        color: UrTokens.muted,
                      ),
                    ),
                  ),
                  if (!locationAllowed) ...[
                    _hairline(),
                    // The ask stands on its own: the door first, the
                    // words under it at the card's whole width — a note
                    // squeezed beside a wide button reads cramped, and
                    // the design's cards breathe instead.
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Center(
                        child: UrPressable(
                          haptic: true,
                          onTap: _asking ? null : _askLocation,
                          child: Container(
                            height: 44,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: UrTokens.blue.withValues(alpha: 0.16),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: UrTokens.blue.withValues(alpha: 0.5),
                              ),
                            ),
                            child: _asking
                                ?  SizedBox.square(
                                    dimension: 16,
                                    child: CircularProgressIndicator(
                                      strokeWidth: 2,
                                      color: UrTokens.blue,
                                    ),
                                  )
                                : Text(
                                    l.urWifiGuardAllow,
                                    style: TextStyle(
                                      fontSize: 14,
                                      fontWeight: FontWeight.w600,
                                      color: UrTokens.blue,
                                    ),
                                  ),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Text(
                        l.urWifiGuardLocation,
                        style: TextStyle(
                            fontSize: 12.5,
                            height: 1.5,
                            color: UrTokens.muted),
                      ),
                    ),
                  ] else if (onWifi &&
                      ssid == null &&
                      !locationServices) ...[
                    // The permission stands and the name still hides: on
                    // Android 12 and later the system's own location
                    // services hide it too — the page carries the word
                    // and the door, the door above the words, the same
                    // read the ask above wears.
                    _hairline(),
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Center(
                        child: UrPressable(
                          haptic: true,
                          onTap: () async {
                            try {
                              await AndroidCore.openLocationSettings();
                            } on Exception catch (e) {
                              if (mounted) setState(() => _error = '$e');
                            }
                            await _read();
                          },
                          child: Container(
                            height: 44,
                            padding: const EdgeInsets.symmetric(
                                horizontal: 20),
                            alignment: Alignment.center,
                            decoration: BoxDecoration(
                              color: UrTokens.blue.withValues(alpha: 0.16),
                              borderRadius: BorderRadius.circular(12),
                              border: Border.all(
                                color: UrTokens.blue.withValues(alpha: 0.5),
                              ),
                            ),
                            child: Text(
                              l.urWifiGuardOpenLocation,
                              style: TextStyle(
                                fontSize: 14,
                                fontWeight: FontWeight.w600,
                                color: UrTokens.blue,
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 12),
                      child: Text(
                        l.urWifiGuardLocationOff,
                        style: TextStyle(
                            fontSize: 12.5,
                            height: 1.5,
                            color: UrTokens.muted),
                      ),
                    ),
                  ] else if (onWifi && ssid != null) ...[
                    _hairline(),
                    _trustRow(name: ssid, onTrust: () => _trust(ssid)),
                  ],
                  for (final name in trusted) ...[
                    _hairline(),
                    _trustedRow(name.toString()),
                  ],
                  if (trusted.isEmpty &&
                      !(locationAllowed && onWifi && ssid != null))
                    Padding(
                      padding: const EdgeInsets.symmetric(vertical: 12),
                      child: Text(
                        l.urWifiGuardTrustedEmpty,
                        style: TextStyle(
                            fontSize: 12.5,
                            height: 1.45,
                            color: UrTokens.faint),
                      ),
                    ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 20),
          UrEntrance(
            index: 4,
            child: Text(
              l.urWifiGuardNote,
              style: TextStyle(
                  fontSize: 12, height: 1.5, color: UrTokens.faint),
            ),
          ),
        ],
      ),
    );
  }

  Widget _hairline() => Container(
        height: 1,
        margin: const EdgeInsets.symmetric(vertical: 1),
        color: UrTokens.border,
      );

  Widget _chip({required String label, required Color color}) => Container(
        padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
        decoration: BoxDecoration(
          color: color.withValues(alpha: 0.14),
          borderRadius: BorderRadius.circular(999),
        ),
        child: Text(
          label,
          style: TextStyle(
            fontSize: 11.5,
            fontWeight: FontWeight.w600,
            color: color,
          ),
        ),
      );

  Widget _ruleRow({
    required String title,
    required String subtitle,
    required bool value,
    required ValueChanged<bool> onChanged,
  }) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const SizedBox(height: 6),
                  Text(
                    title,
                    style: TextStyle(
                        fontSize: 14.5, color: UrTokens.ink),
                  ),
                  const SizedBox(height: 3),
                  Text(
                    subtitle,
                    style: TextStyle(
                        fontSize: 12,
                        height: 1.4,
                        color: UrTokens.muted),
                  ),
                  const SizedBox(height: 6),
                ],
              ),
            ),
            UrSwitch(checked: value, onToggle: () => onChanged(!value)),
          ],
        ),
      );

  /// The row that marks the network the phone stands on trusted.
  Widget _trustRow({
    required String name,
    required VoidCallback onTrust,
  }) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
             Icon(Icons.wifi_rounded, size: 18, color: UrTokens.pink),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(
                    fontSize: 14,
                    fontWeight: FontWeight.w600,
                    color: UrTokens.ink),
              ),
            ),
            UrPressable(
              haptic: true,
              onTap: onTrust,
              child: Container(
                height: 36,
                padding: const EdgeInsets.symmetric(horizontal: 14),
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  color: UrTokens.pink.withValues(alpha: 0.14),
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                      color: UrTokens.pink.withValues(alpha: 0.4)),
                ),
                child: Text(
                  AppLocalizations.of(context).urWifiGuardAdd,
                  style: TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    color: UrTokens.pink,
                  ),
                ),
              ),
            ),
          ],
        ),
      );

  Widget _trustedRow(String name) => Padding(
        padding: const EdgeInsets.symmetric(vertical: 6),
        child: Row(
          children: [
             Icon(Icons.wifi_lock_rounded, size: 18, color: UrTokens.muted),
            const SizedBox(width: 12),
            Expanded(
              child: Text(
                name,
                maxLines: 1,
                overflow: TextOverflow.ellipsis,
                style: TextStyle(fontSize: 14, color: UrTokens.ink),
              ),
            ),
            UrPressable(
              onTap: () => _forget(name),
              child: Container(
                width: 36,
                height: 36,
                alignment: Alignment.center,
                child: Icon(
                  Icons.delete_outline_rounded,
                  size: 18,
                  color: UrTokens.faint,
                ),
              ),
            ),
          ],
        ),
      );
}
