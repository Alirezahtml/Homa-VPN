import 'dart:io' show Platform;

import 'package:material_ui/material_ui.dart';

import '../app_info.dart';
import '../app_settings.dart';
import '../core/android_core.dart';
import '../core/core_controller.dart';
import '../core/diagnostics.dart' show showDiagnostics;
import '../core/models.dart';
import '../l10n/app_localizations.dart';
import 'about_page.dart';
import 'accounts_page.dart';
import 'app_lock.dart' show AccountAvatar;
import 'app_usage_page.dart' show AppUsagePage;
import 'format.dart' show formatBytes, formatDate, ltr;
import 'logs_page.dart' show LogsPage;
import 'servers_page.dart';
import 'profiles.dart'
    show
        profileName,
        profileOf,
        showProfilePicker;
import 'settings_page.dart'
    show
        SettingsPage,
        SettingsSection,
        accentName,
        designName,
        mapKindName,
        mapStyleName,
        showAccentPicker,
        showDesignPicker;
import 'ur_kit.dart';
import 'ur_dns.dart' show UrDnsPage;
import 'widgets.dart'
    show languageNames, languageStyle, runShowingErrors, showToast;
import 'whats_new.dart' show showWhatsNew, whatsNewSections;
import 'world_map.dart' show GlobeStyle, MapKind;
import 'design_style.dart' show scriptSpacing;

/// The URnetwork settings screen, ported as it ships — and carrying every
/// option the app really has, each in its own section: the connections
/// (the servers and the accounts), the protection (the kill switch, the
/// system's always-on guard, the auto-reconnect), the general (the
/// ready-made profiles, the language, the app's own doors), the
/// notifications and the feedback, the session (the idle hang-up, the
/// data limit), the appearance (the home's design — the classic layouts,
/// the Expressive and this one —, the theme's mode, the accent, the map's
/// kind and style), the network and the bypass (each on the page it
/// always had), the battery (the saver and the guide), and the app's own
/// pages — the usage, the diagnostics, the logs, the version's story.
class UrSettingsPage extends StatelessWidget {
  const UrSettingsPage({
    super.key,
    required this.core,
    required this.settings,
    required this.push,
  });

  final CoreController core;
  final AppSettings settings;
  final void Function(String title, Widget page) push;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Container(
      color: UrTokens.bg,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 96),
        children: [
          Text(l.navSettings, style: urTitleStyle(context)),
          const SizedBox(height: 24),

          // Connections: the servers and the accounts, the pages the
          // home's location card opens, as rows of their own.
          UrEntrance(
            index: 1,
            child: _SectionLabel(l.urSectionConnections),
          ),
          UrEntrance(
            index: 1,
            child: _Card(
              children: [
                _NavRow(
                  icon: Icons.public_rounded,
                  label: l.navServers,
                  onTap: () => push(
                    l.navServers,
                    ServersPage(core: core, settings: settings),
                  ),
                ),
                _HairLine(),
                _NavRow(
                  icon: Icons.group_rounded,
                  label: l.navAccounts,
                  onTap: () => push(
                    l.navAccounts,
                    AccountsPage(core: core, settings: settings),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          // Protection: the kill switch that holds the traffic when the
          // path breaks, and Android's own always-on guard.
          if (Platform.isAndroid) ...[
            UrEntrance(index: 2, child: _SectionLabel(l.protection)),
            UrEntrance(
              index: 2,
              child: _Card(
                children: [
                  ValueListenableBuilder<bool>(
                    valueListenable: AndroidCore.killSwitch,
                    builder: (context, on, _) => _SwitchRow(
                      label: l.killSwitch,
                      subtitle: l.killSwitchHint,
                      value: on,
                      onChanged: (v) => runShowingErrors(
                        context,
                        () => AndroidCore.setKillSwitch(v),
                      ),
                    ),
                  ),
                  _HairLine(),
                  _NavRow(
                    icon: Icons.verified_user_outlined,
                    label: l.alwaysOnVpn,
                    value: l.alwaysOnVpnHint,
                    onTap: () => runShowingErrors(
                      context,
                      () => AndroidCore.openVpnSettings(),
                    ),
                  ),
                  _HairLine(),
                  // The caretaker: the tunnel comes back by itself when
                  // the path drops — protection's own third hand.
                  _SwitchRow(
                    label: l.autoReconnect,
                    subtitle: l.autoReconnectHint,
                    value: settings.autoReconnect,
                    onChanged: (v) => settings.update(autoReconnect: v),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 32),
          ],

          // General: the app's own comings and goings — the ready-made
          // profiles first, then the language and the doors the app opens
          // by itself (the connect at open, the boot connect, the
          // auto-install, the address shown). The switches that carry the
          // tunnel's manners live in their own sections now: the
          // notifications and the feedback together, the session's hang-up
          // and the data limit together.
          UrEntrance(index: 3, child: _SectionLabel(l.urSectionGeneral)),
          UrEntrance(
            index: 3,
            child: _Card(
              children: [
                // The profile: the ready-made bundles the app's own
                // switches make, applied in one tap — custom when the
                // settings match none of them.
                _NavRow(
                  icon: Icons.tune_rounded,
                  label: l.profileTitle,
                  value: profileOf(settings) == null
                      ? l.profileCustom
                      : profileName(l, profileOf(settings)!),
                  onTap: () => showProfilePicker(context, settings),
                ),
                _HairLine(),
                _NavRow(
                  icon: Icons.translate_rounded,
                  label: l.language,
                  value: _languageName(settings.language, l),
                  onTap: () => _pickLanguage(context, settings),
                ),
                _SwitchRow(
                  label: l.connectOnOpen,
                  value: settings.connectOnOpen,
                  onChanged: (v) => settings.update(connectOnOpen: v),
                ),
                if (Platform.isAndroid)
                  ValueListenableBuilder<bool>(
                    valueListenable: AndroidCore.autoConnectBoot,
                    builder: (context, on, _) => _SwitchRow(
                      label: l.connectAtBoot,
                      subtitle: l.connectAtBootHint,
                      value: on,
                      onChanged: (v) => runShowingErrors(
                        context,
                        () => AndroidCore.setAutoConnectBoot(v),
                      ),
                    ),
                  ),
                _SwitchRow(
                  label: l.autoInstallApk,
                  subtitle: l.autoInstallApkHint,
                  value: settings.autoInstallApk,
                  onChanged: (v) => settings.update(autoInstallApk: v),
                ),
                _SwitchRow(
                  label: l.showPublicIp,
                  value: settings.showPublicIp,
                  onChanged: (v) => settings.update(showPublicIp: v),
                ),
                if (settings.lockHash.isNotEmpty)
                  _ChoiceRow<int>(
                    icon: Icons.lock_clock_rounded,
                    title: l.lockInBackground,
                    value: settings.lockBackgroundMin,
                    options: [
                      (0, l.lockBgNever),
                      (1, l.lockBgNow),
                      (5, l.lockBgMin5),
                      (15, l.lockBgMin15),
                    ],
                    onChanged: (v) => settings.update(lockBackgroundMin: v),
                  ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          // Notifications and feedback: everything the app says while it
          // runs — the notification's live speed and its flag, the
          // traffic on the page and its unit, the sounds, the haptics,
          // and the screen kept on while the tunnel carries.
          UrEntrance(
            index: 4,
            child: _SectionLabel(l.urSectionNotifications),
          ),
          UrEntrance(
            index: 4,
            child: _Card(
              children: [
                if (Platform.isAndroid) ...[
                  ValueListenableBuilder<bool>(
                    valueListenable: AndroidCore.showSpeed,
                    builder: (context, on, _) => _SwitchRow(
                      label: l.speedInNotification,
                      value: on,
                      onChanged: (v) => runShowingErrors(
                        context,
                        () => AndroidCore.setShowSpeed(v),
                      ),
                    ),
                  ),
                  ValueListenableBuilder<bool>(
                    valueListenable: AndroidCore.notifFlag,
                    builder: (context, on, _) => _SwitchRow(
                      label: l.notifFlag,
                      subtitle: l.notifFlagHint,
                      value: on,
                      onChanged: (v) => runShowingErrors(
                        context,
                        () => AndroidCore.setNotifFlag(v),
                      ),
                    ),
                  ),
                ],
                _SwitchRow(
                  label: l.showTraffic,
                  value: settings.showTraffic,
                  onChanged: (v) => settings.update(showTraffic: v),
                ),
                _ChoiceRow<bool>(
                  icon: Icons.numbers_rounded,
                  title: l.rateUnit,
                  value: settings.rateBits,
                  options: [(false, 'KB/s'), (true, 'Mbps')],
                  onChanged: (v) => settings.update(rateBits: v),
                ),
                _SwitchRow(
                  label: l.soundFeedback,
                  value: settings.soundFeedback,
                  onChanged: (v) => settings.update(soundFeedback: v),
                ),
                _SwitchRow(
                  label: l.hapticFeedback,
                  value: settings.hapticFeedback,
                  onChanged: (v) => settings.update(hapticFeedback: v),
                ),
                _SwitchRow(
                  label: l.keepScreenOn,
                  value: settings.keepScreenOn,
                  onChanged: (v) => settings.update(keepScreenOn: v),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          // The session: how the tunnel hangs up and how much it carries —
          // the idle hang-up and its timer, the session's data limit and
          // its amount.
          UrEntrance(index: 5, child: _SectionLabel(l.urSectionSession)),
          UrEntrance(
            index: 5,
            child: _Card(
              children: [
                _SwitchRow(
                  label: l.idleDisconnect,
                  subtitle: l.idleDisconnectHint,
                  value: settings.idleDisconnect,
                  onChanged: (v) => settings.update(idleDisconnect: v),
                ),
                Opacity(
                  opacity: settings.idleDisconnect ? 1 : 0.5,
                  child: _ChoiceRow<int>(
                    icon: Icons.timer_outlined,
                    title: l.idleTimeout,
                    value: settings.idleTimeoutMin,
                    options: [
                      (5, l.minutes5),
                      (10, l.minutes10),
                      (15, l.minutes15),
                      (30, l.minutes30),
                      (60, l.minutes60),
                    ],
                    onChanged: settings.idleDisconnect
                        ? (v) => settings.update(idleTimeoutMin: v)
                        : null,
                  ),
                ),
                _SwitchRow(
                  label: l.dataLimit,
                  subtitle: l.dataLimitHint,
                  value: settings.dataLimit,
                  onChanged: (v) => settings.update(dataLimit: v),
                ),
                Opacity(
                  opacity: settings.dataLimit ? 1 : 0.5,
                  child: _ChoiceRow<int>(
                    icon: Icons.save_alt_rounded,
                    title: l.dataLimitAmount,
                    value: settings.dataLimitMb,
                    options: [
                      (256, l.mb256),
                      (512, l.mb512),
                      (1024, l.mb1024),
                      (2048, l.mb2048),
                      (5120, l.mb5120),
                      (10240, l.mb10240),
                      (25600, l.mb25600),
                      (51200, l.mb51200),
                      (102400, l.mb102400),
                    ],
                    onChanged: settings.dataLimit
                        ? (v) => settings.update(dataLimitMb: v)
                        : null,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          // Appearance: the home's own design — the classic layouts, the
          // Expressive, and this one, one tap away —, the theme's mode,
          // the accent's light, and the map's kind and style the other
          // homes carry.
          UrEntrance(index: 6, child: _SectionLabel(l.urSectionAppearance)),
          UrEntrance(
            index: 4,
            child: _Card(
              children: [
                _NavRow(
                  icon: Icons.style_rounded,
                  label: l.designTitle,
                  value: designName(l, settings),
                  onTap: () => showDesignPicker(context, settings),
                ),
                _HairLine(),
                _ChoiceRow<ThemeMode>(
                  icon: Icons.brightness_6_outlined,
                  title: l.theme,
                  value: settings.themeMode,
                  options: [
                    (ThemeMode.system, l.themeSystem),
                    (ThemeMode.light, l.themeLight),
                    (ThemeMode.dark, l.themeDark),
                  ],
                  onChanged: (v) => settings.update(themeMode: v),
                ),
                _HairLine(),
                _NavRow(
                  icon: Icons.palette_outlined,
                  label: l.accentColor,
                  value: accentName(context, settings),
                  onTap: () => showAccentPicker(context, settings),
                ),
                _HairLine(),
                _ChoiceRow<String>(
                  icon: Icons.map_rounded,
                  title: l.mapKind,
                  value: settings.mapKind,
                  options: [
                    for (final kind in MapKind.values)
                      (kind.name, mapKindName(l, kind)),
                  ],
                  onChanged: (v) => settings.update(mapKind: v),
                ),
                _HairLine(),
                _ChoiceRow<String>(
                  icon: Icons.public_rounded,
                  title: l.mapStyle,
                  value: settings.mapStyle,
                  options: [
                    for (final style in GlobeStyle.values)
                      (style.name, mapStyleName(l, style)),
                  ],
                  onChanged: (v) => settings.update(mapStyle: v),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          // Network: how the traffic goes — each section keeps the page
          // it always had, the port opens it as the home does.
          UrEntrance(index: 7, child: _SectionLabel(l.groupNetwork)),
          UrEntrance(
            index: 7,
            child: _Card(
              children: [
                _NavRow(
                  icon: Icons.vpn_lock_outlined,
                  label: l.sectionConnection,
                  onTap: () => push(
                    l.sectionConnection,
                    SettingsPage(
                      core: core,
                      settings: settings,
                      section: SettingsSection.connection,
                    ),
                  ),
                ),
                _HairLine(),
                _NavRow(
                  icon: Icons.alt_route_rounded,
                  label: l.sectionRouting,
                  onTap: () => push(
                    l.sectionRouting,
                    SettingsPage(
                      core: core,
                      settings: settings,
                      section: SettingsSection.routing,
                    ),
                  ),
                ),
                _HairLine(),
                _NavRow(
                  icon: Icons.dns_rounded,
                  label: l.sectionDns,
                  onTap: () => push(
                    l.sectionDns,
                    UrDnsPage(core: core, settings: settings),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          // Bypass: what helps when the way is blocked — the same entries
          // every design's settings carry: WARP first, the relays, the
          // TLS fragment, the upstream proxy, and the عمومی connection
          // last — no design's list a row short.
          UrEntrance(index: 8, child: _SectionLabel(l.sectionBypass)),
          UrEntrance(
            index: 10,
            child: _Card(
              children: [
                _NavRow(
                  icon: Icons.cloud_outlined,
                  label: l.warp,
                  onTap: () => push(
                    l.warp,
                    SettingsPage(
                      core: core,
                      settings: settings,
                      section: SettingsSection.warp,
                    ),
                  ),
                ),
                _HairLine(),
                _NavRow(
                  icon: Icons.cloud_outlined,
                  label: l.apiRelay,
                  onTap: () => push(
                    l.apiRelay,
                    SettingsPage(
                      core: core,
                      settings: settings,
                      section: SettingsSection.relay,
                    ),
                  ),
                ),
                _HairLine(),
                _NavRow(
                  icon: Icons.content_cut_rounded,
                  label: l.tlsFragment,
                  onTap: () => push(
                    l.tlsFragment,
                    SettingsPage(
                      core: core,
                      settings: settings,
                      section: SettingsSection.fragment,
                    ),
                  ),
                ),
                _HairLine(),
                _NavRow(
                  icon: Icons.lan_outlined,
                  label: l.upstreamProxy,
                  onTap: () => push(
                    l.upstreamProxy,
                    SettingsPage(
                      core: core,
                      settings: settings,
                      section: SettingsSection.upstreamProxy,
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 32),

          // Battery: the OEMs' battery killers — the one card that keeps
          // the tunnel alive after the screen locks.
          if (Platform.isAndroid) ...[
            UrEntrance(index: 9, child: _SectionLabel(l.batteryWizardTitle)),
            UrEntrance(
              index: 9,
              child: _Card(
                children: [
                  // The saver's own quiet: the animations and the pulses
                  // step down — the switch that lives beside the battery
                  // guide, where the question "why does my battery drain"
                  // is answered from both sides.
                  _SwitchRow(
                    label: l.batterySaver,
                    subtitle: l.urBatterySaverNote,
                    value: settings.batterySaver,
                    onChanged: (v) => settings.update(batterySaver: v),
                  ),
                ],
              ),
            ),
            UrEntrance(index: 9, child: _BatteryCard()),
            const SizedBox(height: 32),
          ],

          // App: the usage, the logs, the version's story and the app's
          // own page.
          UrEntrance(index: 10, child: _SectionLabel(l.groupApp)),
          UrEntrance(
            index: 10,
            child: _Card(
              children: [
                if (Platform.isAndroid) ...[
                  _NavRow(
                    icon: Icons.pie_chart_rounded,
                    label: l.usageTitle,
                    value: l.usageRowHint,
                    onTap: () => push(l.usageTitle, const AppUsagePage()),
                  ),
                  _HairLine(),
                  _NavRow(
                    icon: Icons.healing_rounded,
                    label: l.diagnosticsRun,
                    value: l.diagnosticsHint,
                    onTap: () => showDiagnostics(context, core),
                  ),
                  _HairLine(),
                ],
                _VerboseRow(core: core),
                _HairLine(),
                _NavRow(
                  icon: Icons.receipt_long_outlined,
                  label: l.navLogs,
                  onTap: () => push(l.navLogs, LogsPage(core: core)),
                ),
                _HairLine(),
                _NavRow(
                  icon: Icons.new_releases_outlined,
                  label: l.urWhatsNew,
                  value: appVersion == '0.0.0' ? '' : appVersion,
                  onTap: whatsNewSections(l, appVersion).isEmpty
                      ? null
                      : () => showWhatsNew(context, settings),
                ),
                _HairLine(),
                _NavRow(
                  icon: Icons.system_update_rounded,
                  label: l.urAboutUpdates,
                  onTap: () => push(
                    l.navAbout,
                    AboutPage(core: core, settings: settings),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
        ],
      ),
    );
  }

  String _languageName(String code, AppLocalizations l) {
    if (code.isEmpty) return l.languageSystem;
    return languageNames[code] ?? code;
  }

  /// The language sheet: the app's languages in their own names, the
  /// system first. A pick applies at once.
  Future<void> _pickLanguage(BuildContext context, AppSettings s) async {
    final l = AppLocalizations.of(context);
    await showModalBottomSheet<void>(
      context: context,
      showDragHandle: true,
      // the sheet's own ground: the night's sheet black, the day's
      // white
      backgroundColor: Theme.of(context).brightness == Brightness.dark
          ? const Color(0xFF141414)
          : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) => SafeArea(
        child: ListenableBuilder(
          listenable: s,
          builder: (context, _) => Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
            child: SingleChildScrollView(
              child: Column(
                mainAxisSize: MainAxisSize.min,
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  Text(l.language, style: urTitleStyle(context).copyWith(fontSize: 18)),
                  const SizedBox(height: 12),
                  _LangTile(
                    label: l.languageSystem,
                    style: null,
                    selected: s.language.isEmpty,
                    onTap: () {
                      s.update(language: '');
                      Navigator.of(context).pop();
                    },
                  ),
                  for (final code in AppSettings.supportedLanguages)
                    _LangTile(
                      label: languageNames[code] ?? code,
                      style: languageStyle(code),
                      selected: s.language == code,
                      onTap: () {
                        s.update(language: code);
                        Navigator.of(context).pop();
                      },
                    ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _LangTile extends StatelessWidget {
  const _LangTile({
    required this.label,
    required this.style,
    required this.selected,
    required this.onTap,
  });

  final String label;
  final TextStyle? style;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final on = selected;
    return UrPressable(
      onTap: onTap,
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        margin: const EdgeInsets.symmetric(vertical: 3),
        decoration: BoxDecoration(
          color: on ? UrTokens.bgTinted : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(
            color: on
                ? UrTokens.pink.withValues(alpha: 0.35)
                : UrTokens.border,
          ),
        ),
        child: Row(
          children: [
            Expanded(
              child: Text(
                label,
                style: (style ?? const TextStyle()).copyWith(
                  fontSize: 14.5,
                  color: UrTokens.ink,
                ),
              ),
            ),
            if (on)
               Icon(Icons.check_rounded, size: 18, color: UrTokens.pink),
          ],
        ),
      ),
    );
  }
}

/// The section's twelve-point label, the original's muted ink.
class _SectionLabel extends StatelessWidget {
  const _SectionLabel(this.text);
  final String text;

  @override
  Widget build(BuildContext context) => Padding(
        padding: const EdgeInsets.only(bottom: 8),
        child: Text(
          text,
          style:  TextStyle(fontSize: 12, color: UrTokens.muted),
        ),
      );
}

/// The tinted card every section's rows sit in, the original's bgTinted at
/// twelve points of radius.
class _Card extends StatelessWidget {
  const _Card({required this.children});
  final List<Widget> children;

  @override
  Widget build(BuildContext context) => Container(
        decoration: BoxDecoration(
          color: UrTokens.bgTinted,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(children: children),
      );
}

/// The hairline between two rows of one card.
class _HairLine extends StatelessWidget {
  const _HairLine();

  @override
  Widget build(BuildContext context) =>
      Container(height: 1, color: UrTokens.border);
}

/// One row that opens something: the icon in the muted ink, the label, the
/// trailing value, and the caret that says it opens.
class _NavRow extends StatelessWidget {
  const _NavRow({
    required this.icon,
    required this.label,
    this.value,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final String? value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return UrPressable(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
        child: Row(
          children: [
            Icon(icon, size: 20, color: UrTokens.muted),
            const SizedBox(width: 14),
            Expanded(
              child: Text(
                label,
                style:
                     TextStyle(fontSize: 14.5, color: UrTokens.ink),
              ),
            ),
            if (value != null && value!.isNotEmpty) ...[
              const SizedBox(width: 8),
              Flexible(
                child: Text(
                  value!,
                  // the value reads whole: a wide language or a long
                  // address bends to its own lines, never an ellipsis
                  style:  TextStyle(
                      fontSize: 13.5, color: UrTokens.muted),
                ),
              ),
            ],
            if (onTap != null)
               Icon(Icons.chevron_right_rounded,
                  size: 20, color: UrTokens.muted),
          ],
        ),
      ),
    );
  }
}

/// One switch row: the label (and its note) at the start, the app's own
/// switch at the end, its 48 dp touch target spacing the rows the way the
/// original's do.
class _SwitchRow extends StatelessWidget {
  const _SwitchRow({
    required this.label,
    required this.value,
    required this.onChanged,
    this.subtitle,
  });

  final String label;
  final String? subtitle;
  final bool value;
  final ValueChanged<bool>? onChanged;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: Row(
        children: [
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                const SizedBox(height: 2),
                Text(
                  label,
                  style:
                       TextStyle(fontSize: 14.5, color: UrTokens.ink),
                ),
                if (subtitle != null) ...[
                  const SizedBox(height: 2),
                  Text(
                    subtitle!,
                    style:  TextStyle(
                        fontSize: 12, color: UrTokens.muted),
                  ),
                ],
                const SizedBox(height: 2),
              ],
            ),
          ),
          UrSwitch(
            checked: value,
            onToggle: () => onChanged?.call(!value),
          ),
        ],
      ),
    );
  }
}

/// One row that picks a value: the current choice's name at the end and a
/// tap that opens the app's own sheet with the options. [onChanged] null
/// reads as off — the row stands still without its caret.
class _ChoiceRow<T> extends StatelessWidget {
  const _ChoiceRow({
    required this.icon,
    required this.title,
    required this.value,
    required this.options,
    required this.onChanged,
  });

  final IconData icon;
  final String title;
  final T value;
  final List<(T, String)> options;
  final ValueChanged<T>? onChanged;

  @override
  Widget build(BuildContext context) {
    final current = options.firstWhere(
      (o) => o.$1 == value,
      orElse: () => (value, ''),
    );
    return _NavRow(
      icon: icon,
      label: title,
      value: current.$2,
      onTap: onChanged == null ? null : () => _pick(context),
    );
  }

  Future<void> _pick(BuildContext context) async {
    final picked = await showModalBottomSheet<T>(
      context: context,
      showDragHandle: true,
      // the sheet's own ground: the night's sheet black, the day's
      // white
      backgroundColor: Theme.of(context).brightness == Brightness.dark
          ? const Color(0xFF141414)
          : Colors.white,
      shape: const RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
      ),
      builder: (context) => SafeArea(
        child: Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                Text(
                  title,
                  style: urTitleStyle(context).copyWith(fontSize: 18),
                ),
                const SizedBox(height: 12),
                for (final (v, name) in options)
                  _LangTile(
                    label: name,
                    style: null,
                    selected: v == value,
                    onTap: () => Navigator.of(context).pop(v),
                  ),
              ],
            ),
          ),
        ),
      ),
    );
    if (picked != null) onChanged!(picked);
  }
}

/// The core's verbose logging: the flag lives in the core's own config,
/// read once at the page's arrival and written through the API — the same
/// walk the section pages take, nothing of the core's own touched.
class _VerboseRow extends StatefulWidget {
  const _VerboseRow({required this.core});

  final CoreController core;

  @override
  State<_VerboseRow> createState() => _VerboseRowState();
}

class _VerboseRowState extends State<_VerboseRow> {
  bool? _verbose;
  bool _saving = false;

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    try {
      final config = await widget.core.settings();
      if (!mounted) return;
      final logging = config['logging'];
      setState(() {
        _verbose = logging is Map<String, Object?>
            ? logging['verbose'] == true
            : false;
      });
    } on Exception {
      if (!mounted) return;
      setState(() => _verbose = null);
    }
  }

  Future<void> _toggle(bool v) async {
    if (_saving) return;
    setState(() => _saving = true);
    final ok = await runShowingErrors(
      context,
      () => widget.core.editSettings((config) {
        final logging = switch (config['logging']) {
          final Map<String, Object?> m => m,
          _ => <String, Object?>{},
        };
        logging['verbose'] = v;
        config['logging'] = logging;
      }),
    );
    if (!mounted) return;
    setState(() => _saving = false);
    if (ok) {
      await _load();
      if (mounted) {
        showToast(context, AppLocalizations.of(context).saved);
      }
    }
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return _SwitchRow(
      label: l.verboseLogging,
      subtitle: l.verboseLoggingHint,
      value: _verbose ?? false,
      onChanged: _verbose == null ? null : (v) => _toggle(v),
    );
  }
}

/// The greens and reds the design paints its states with — the battery
/// card's exemption mark and the warning beside it.
const _green = Color(0xFF31D70B);
const _red = Color(0xFFFF6C58);

/// The battery guide: the OEMs' battery killers — what state the system's
/// exemption stands in, and the two doors, the system's permit dialog and
/// the battery settings.
class _BatteryCard extends StatefulWidget {
  const _BatteryCard();

  @override
  State<_BatteryCard> createState() => _BatteryCardState();
}

class _BatteryCardState extends State<_BatteryCard> with WidgetsBindingObserver {
  bool? _ignored;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _refresh();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// The permit's answer comes from the system's own dialog: the app
  /// sits behind it while the user decides, so the moment that matters
  /// is the return — the state is read again when the app comes back to
  /// the front, and the card shows the exemption the moment it exists.
  /// (The old read waited 600 ms after the tap — while the dialog still
  /// stood — so a granted permit was drawn as a warning until the page
  /// was reopened.)
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _refresh();
  }

  Future<void> _refresh() async {
    final ignored = await AndroidCore.batteryIgnored();
    if (!mounted) return;
    setState(() => _ignored = ignored);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final ignored = _ignored;
    return Container(
      decoration: BoxDecoration(
        color: UrTokens.bgTinted,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l.batteryWizardBody,
            style:  TextStyle(
              fontSize: 13.5,
              height: 1.35,
              color: UrTokens.ink,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            l.batteryWizardSteps,
            style:  TextStyle(
              fontSize: 12,
              height: 1.35,
              color: UrTokens.muted,
            ),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              // The mark lands with its own small pop: the exemption's
              // arrival is felt, not merely read.
              TweenAnimationBuilder<double>(
                tween: Tween(end: ignored == true ? 1.0 : 0.0),
                duration: const Duration(milliseconds: 420),
                curve: Curves.easeOutBack,
                builder: (context, t, child) => Transform.scale(
                  scale: 0.6 + 0.4 * t.clamp(0.0, 1.0),
                  child: Opacity(opacity: t.clamp(0.0, 1.0), child: child),
                ),
                child: Icon(
                  ignored == true
                      ? Icons.check_circle_rounded
                      : Icons.warning_amber_rounded,
                  size: 18,
                  color: ignored == true ? _green : _red,
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  ignored == true ? l.batteryWizardOk : l.batteryWizardState,
                  style: TextStyle(
                    fontSize: 13.5,
                    color: UrTokens.ink,
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 12),
          Wrap(
            spacing: 8,
            runSpacing: 8,
            children: [
              if (ignored != true)
                _PillButton(
                  fill: true,
                  icon: Icons.battery_saver_rounded,
                  label: l.batteryWizardPermit,
                  onTap: () async {
                    await AndroidCore.requestIgnoreBattery();
                    if (!mounted) return;
                    await Future<void>.delayed(
                      const Duration(milliseconds: 600),
                    );
                    _refresh();
                  },
                ),
              _PillButton(
                fill: false,
                icon: Icons.tune_rounded,
                label: l.batteryWizardOpen,
                onTap: AndroidCore.openBatterySettings,
              ),
            ],
          ),
        ],
      ),
    );
  }
}

/// The card's two actions: the filled pill for the permit, the hairline
/// outline for the system's settings — the app's own press under both.
class _PillButton extends StatelessWidget {
  const _PillButton({
    required this.fill,
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final bool fill;
  final IconData icon;
  final String label;
  final Future<void> Function() onTap;

  @override
  Widget build(BuildContext context) {
    return UrPressable(
      onTap: () => onTap(),
      child: Container(
        height: 44,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        alignment: Alignment.center,
        decoration: BoxDecoration(
          color: fill ? UrTokens.blue : Colors.transparent,
          borderRadius: BorderRadius.circular(12),
          border: fill ? null : Border.all(color: UrTokens.border),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              icon,
              size: 18,
              color: fill ? Colors.white : UrTokens.muted,
            ),
            const SizedBox(width: 8),
            Text(
              label,
              style: TextStyle(
                fontSize: 14,
                fontWeight: FontWeight.w600,
                color: fill ? Colors.white : UrTokens.ink,
              ),
            ),
          ],
        ),
      ),
    );
  }
}

/// The drawer's profile and usage card, the original's ConnectPlanCard
/// read for this app: the active account with its avatar and its email
/// under the name (the original's plan and account line), and under them
/// the original's own usage bar — the used share in the blue, the
/// remaining in the faint ink, each share never smaller than one and a
/// half percent so a near-empty bar still reads. An account without a
/// quota, or no account at all, wears the session's own traffic in the
/// bar instead — the send in the blue, the receive in the faint ink.
class UrPlanCard extends StatelessWidget {
  const UrPlanCard({
    super.key,
    required this.status,
    required this.settings,
  });

  final CoreStatus status;
  final AppSettings settings;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final account = status.activeAccount;
    final usage = account?.usage;
    final name = account == null
        ? ''
        : (settings.accountNames[account.id] ?? account.name);

    return Container(
      decoration: BoxDecoration(
        color: UrTokens.bgTinted,
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.all(16),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            l.urProfile,
            style: TextStyle(
              fontSize: 13,
              fontWeight: FontWeight.w600,
              letterSpacing: scriptSpacing(l.urProfile, 0.3),
              color: UrTokens.muted,
            ),
          ),
          if (account != null) ...[
            const SizedBox(height: 12),
            Row(
              children: [
                AccountAvatar(
                  name: name,
                  avatarKey: settings.accountAvatars[account.id] ?? '',
                  active: true,
                  size: 40,
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(
                        name.isEmpty ? l.urNoData : name,
                        maxLines: 2,
                        style: TextStyle(
                          fontSize: 16,
                          fontWeight: FontWeight.w700,
                          height: 1.2,
                          color: UrTokens.ink,
                        ),
                      ),
                      if (account.email.isNotEmpty)
                        Text(
                          account.email,
                          maxLines: 2,
                          style: TextStyle(
                            fontSize: 13,
                            height: 1.3,
                            color: UrTokens.muted,
                          ),
                        ),
                    ],
                  ),
                ),
              ],
            ),
          ],
          const SizedBox(height: 14),
          if (usage != null &&
              !usage.unlimited &&
              usage.limitBytes > 0)
            _QuotaBar(usage: usage)
          else ...[
            _SessionBar(up: status.traffic?.up ?? 0, down: status.traffic?.down ?? 0),
            const SizedBox(height: 10),
            Row(
              children: [
                Text(
                  usage == null
                      ? l.urUsageTotal
                      : (usage.unlimited || usage.limitBytes == 0
                          ? l.unlimitedQuota
                          : l.usedOf(
                              ltr(formatBytes(usage.usedBytes)),
                              ltr(formatBytes(usage.limitBytes)),
                            )),
                  style: TextStyle(
                    fontSize: 12.5,
                    height: 1.3,
                    color: UrTokens.muted,
                  ),
                ),
                const Spacer(),
                if (usage != null && usage.resetAt != null)
                  Flexible(
                    child: Text(
                      l.resets(formatDate(l, usage.resetAt!)),
                      textAlign: TextAlign.end,
                      style: TextStyle(
                        fontSize: 12.5,
                        height: 1.3,
                        color: UrTokens.faint,
                      ),
                    ),
                  ),
              ],
            ),
          ],
        ],
      ),
    );
  }
}

/// The quota's own bar, the original's UsageBar: the used share in the
/// blue, the remaining in the faint ink, the used share never smaller
/// than one and a half percent of the whole so a light month still reads.
class _QuotaBar extends StatelessWidget {
  const _QuotaBar({required this.usage});

  final Usage usage;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final total = usage.limitBytes;
    // the used share stays inside the quota, whatever the core says back
    final used = usage.usedBytes.clamp(0, total).toInt();
    final remaining = total - used;
    // the 1.5 percent floor the original inflates a small share with
    double share(int bytes) =>
        total <= 0 ? 0 : (bytes / total).clamp(0.015, 1.0).toDouble();
    final usedShare = share(used);
    final restShare = share(remaining);
    final sum = usedShare + restShare;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: SizedBox(
            height: 12,
            // the full width: the Stack sizes itself by its one loose
            // child, and the fraction would shrink the whole pill to the
            // used share without the width forced through
            width: double.infinity,
            child: Stack(
              children: [
                // the remaining share: the full seat the used bar rides
                // over
                Positioned.fill(
                  child: ColoredBox(
                    color: UrTokens.faint.withValues(alpha: 0.55),
                  ),
                ),
                // the used share walks to its place: the width glides on
                // the soft ease whenever the quota's numbers move, the
                // bar answering the account instead of snapping. The
                // reduce-motion world lands in one frame.
                AnimatedFractionallySizedBox(
                  alignment: AlignmentDirectional.centerStart,
                  widthFactor: (usedShare / sum).clamp(0.015, 1.0),
                  heightFactor: 1,
                  duration: Duration(
                    milliseconds:
                        MediaQuery.of(context).disableAnimations ? 1 : 450,
                  ),
                  curve: Curves.easeOutCubic,
                  child:  ColoredBox(color: UrTokens.blue),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            _legendDot(UrTokens.blue),
            const SizedBox(width: 6),
            Text(l.urUsageUsed,
                style:
                     TextStyle(fontSize: 12.5, color: UrTokens.muted)),
            const SizedBox(width: 14),
            _legendDot(UrTokens.faint),
            const SizedBox(width: 6),
            Text(l.urUsageAvailable,
                style:
                     TextStyle(fontSize: 12.5, color: UrTokens.muted)),
            const Spacer(),
            Text(
              '${ltr(formatBytes(used))} / ${ltr(formatBytes(total))}',
              style:  TextStyle(
                  fontSize: 12.5, color: UrTokens.faint),
            ),
          ],
        ),
      ],
    );
  }
}

/// The session's own traffic in the original's bar shape: the send in
/// the blue, the receive in the faint ink.
class _SessionBar extends StatelessWidget {
  const _SessionBar({required this.up, required this.down});

  final int up;
  final int down;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final total = up + down;
    double share(int bytes) =>
        total <= 0 ? 0 : (bytes / total).clamp(0.015, 1.0).toDouble();
    final upShare = share(up);
    final downShare = share(down);
    final sum = upShare + downShare;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ClipRRect(
          borderRadius: BorderRadius.circular(6),
          child: SizedBox(
            height: 12,
            // the full width, the way the quota's own bar takes it: the
            // fraction's seat needs the width forced through
            width: double.infinity,
            child: total <= 0
                ? ColoredBox(
                    color: UrTokens.faint.withValues(alpha: 0.3))
                : Stack(
                    children: [
                      // the receive share under the send's: the full
                      // seat the used bar rides over
                      Positioned.fill(
                        child: ColoredBox(
                          color:
                              UrTokens.faint.withValues(alpha: 0.55),
                        ),
                      ),
                      // the send's share glides to its place whenever
                      // the session's numbers move; reduce-motion lands
                      // in one frame
                      AnimatedFractionallySizedBox(
                        alignment: AlignmentDirectional.centerStart,
                        widthFactor: (upShare / sum).clamp(0.015, 1.0),
                        heightFactor: 1,
                        duration: Duration(
                          milliseconds:
                              MediaQuery.of(context).disableAnimations ? 1 : 450,
                        ),
                        curve: Curves.easeOutCubic,
                        child: ColoredBox(color: UrTokens.blue),
                      ),
                    ],
                  ),
          ),
        ),
        const SizedBox(height: 10),
        Row(
          children: [
            _legendDot(UrTokens.blue),
            const SizedBox(width: 6),
            Text('${l.urSpeedUp} ${ltr(formatBytes(up))}',
                style:
                     TextStyle(fontSize: 12.5, color: UrTokens.muted)),
            const SizedBox(width: 14),
            _legendDot(UrTokens.faint),
            const SizedBox(width: 6),
            Text('${l.urSpeedDown} ${ltr(formatBytes(down))}',
                style:
                     TextStyle(fontSize: 12.5, color: UrTokens.muted)),
          ],
        ),
      ],
    );
  }
}

Widget _legendDot(Color color) => Container(
      width: 8,
      height: 8,
      decoration: BoxDecoration(color: color, shape: BoxShape.circle),
    );
