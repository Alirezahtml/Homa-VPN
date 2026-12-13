import 'dart:io' show Platform;

import 'package:material_ui/material_ui.dart';

import '../app_settings.dart';
import '../core/android_core.dart';
import '../l10n/app_localizations.dart';
import 'widgets.dart' show runShowingErrors;

/// The connection's ready-made profiles: each one a bundle of the
/// settings the app really carries, applied in one tap — no new behavior
/// invented, only the same switches the pages hold, gathered.
///
/// The profile a build sits in is derived from the settings themselves:
/// when the user moves one of the underlying switches by hand, the row
/// reads custom — the bundles own nothing, they only set.
enum ConnectionProfile { standard, gaming, stability, saver }

/// The profile [s] sits in, or null when the settings match no bundle —
/// the custom state.
ConnectionProfile? profileOf(AppSettings s) {
  final android = Platform.isAndroid;
  final reconnect = android && s.autoReconnect;
  final g = s.gamingProfile;
  final b = s.batterySaver;
  final k = s.keepScreenOn;
  if (!g && !b && !reconnect && !k) return ConnectionProfile.standard;
  if (g && !b && !reconnect && k) return ConnectionProfile.gaming;
  if (g && !b && reconnect && !k) return ConnectionProfile.stability;
  if (!g && b && !reconnect && !k) return ConnectionProfile.saver;
  return null;
}

/// Applies [profile]'s bundle to [s]: the live delay and the fresh pings
/// (gaming), the auto-reconnect (Android's own guard), the screen kept on
/// while the tunnel runs, and the battery saver's quiet. The switches the
/// pages hold are the ones written, so the profile is nothing but a
/// shortcut to them.
///
/// The gaming bundle's notification speed is NOT written here — the
/// caller pairs the apply with [AndroidCore.setShowSpeed] the way the
/// settings' own row does, so the error lands where the user taps.
void applyProfile(AppSettings s, ConnectionProfile profile) {
  final android = Platform.isAndroid;
  switch (profile) {
    case ConnectionProfile.standard:
      s.update(
        gamingProfile: false,
        batterySaver: false,
        keepScreenOn: false,
        autoReconnect: android ? false : null,
      );
    case ConnectionProfile.gaming:
      s.update(
        gamingProfile: true,
        batterySaver: false,
        keepScreenOn: true,
        autoReconnect: android ? false : null,
      );
    case ConnectionProfile.stability:
      s.update(
        gamingProfile: true,
        batterySaver: false,
        keepScreenOn: false,
        autoReconnect: android ? true : null,
      );
    case ConnectionProfile.saver:
      s.update(
        gamingProfile: false,
        batterySaver: true,
        keepScreenOn: false,
        autoReconnect: android ? false : null,
      );
  }
}

/// The profile's name in [l].
String profileName(AppLocalizations l, ConnectionProfile profile) =>
    switch (profile) {
      ConnectionProfile.standard => l.profileStandard,
      ConnectionProfile.gaming => l.profileGaming,
      ConnectionProfile.stability => l.profileStability,
      ConnectionProfile.saver => l.profileSaver,
    };

/// The profile's one-line word about what it sets.
String profileHint(AppLocalizations l, ConnectionProfile profile) =>
    switch (profile) {
      ConnectionProfile.standard => l.profileStandardHint,
      ConnectionProfile.gaming => l.profileGamingHint,
      ConnectionProfile.stability => l.profileStabilityHint,
      ConnectionProfile.saver => l.profileSaverHint,
    };

/// The profile picker: the app's own bottom sheet, the four bundles with
/// their words, the one the settings sit in checked. A tap applies the
/// bundle and the settings follow — the rows elsewhere read the same
/// switches, so every page agrees at once.
Future<void> showProfilePicker(BuildContext context, AppSettings s) async {
  await showModalBottomSheet<void>(
    context: context,
    showDragHandle: true,
    backgroundColor: Theme.of(context).brightness == Brightness.dark
        ? const Color(0xFF141414)
        : Colors.white,
    shape: const RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(28)),
    ),
    builder: (sheetContext) => SafeArea(
      child: ListenableBuilder(
        listenable: s,
        builder: (context, _) => Padding(
          padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              Text(
                AppLocalizations.of(context).profileTitle,
                style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w700,
                    ),
              ),
              const SizedBox(height: 12),
              for (final profile in ConnectionProfile.values)
                _ProfileTile(
                  settings: s,
                  profile: profile,
                  selected: profileOf(s) == profile,
                  onTap: () async {
                    applyProfile(s, profile);
                    // The gaming bundle's own hand: the notification's
                    // live speed turns on with it — the error, if the
                    // core refuses, lands on the page that opened the
                    // sheet.
                    if (Platform.isAndroid &&
                        profile == ConnectionProfile.gaming &&
                        !AndroidCore.showSpeed.value) {
                      await runShowingErrors(
                        context,
                        () => AndroidCore.setShowSpeed(true),
                      );
                    }
                    if (sheetContext.mounted) {
                      Navigator.of(sheetContext).pop();
                    }
                  },
                ),
            ],
          ),
        ),
      ),
    ),
  );
}

/// One profile's row: the name and its word, the check when the settings
/// sit inside the bundle, the whole row the tap.
class _ProfileTile extends StatelessWidget {
  const _ProfileTile({
    required this.settings,
    required this.profile,
    required this.selected,
    required this.onTap,
  });

  final AppSettings settings;
  final ConnectionProfile profile;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final scheme = theme.colorScheme;
    final custom = profileOf(settings) == null;
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(14),
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
        child: Row(
          children: [
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    profileName(l, profile),
                    style: theme.textTheme.bodyLarge?.copyWith(
                      fontWeight: FontWeight.w600,
                      color: selected ? scheme.primary : scheme.onSurface,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    profileHint(l, profile),
                    style: theme.textTheme.bodySmall?.copyWith(
                      color: scheme.onSurfaceVariant,
                    ),
                  ),
                ],
              ),
            ),
            if (selected)
              Icon(Icons.check_rounded, color: scheme.primary)
            else if (custom)
              const SizedBox.shrink(),
          ],
        ),
      ),
    );
  }
}
