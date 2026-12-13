import 'dart:io' show Platform;

import 'package:material_ui/material_ui.dart';

import '../core/android_core.dart';
import '../l10n/app_localizations.dart';
import 'bypass_apps_page.dart';
import 'sound.dart' show AppSounds, SoundCue;
import 'widgets.dart' show runShowingErrors;

/// The phone's own door on the home page: which apps the tunnel takes —
/// one chosen app, the local proxy alone, every app on the phone, or the
/// chosen apps. Four seats, the original's words and order: the chosen
/// app, the proxy, all apps, the chosen apps.
///
/// The bar listens to the notifiers [AndroidCore] keeps, so it never
/// polls: a change from the settings or the apps' page lands here the
/// moment it happens. A computer has its modes by name instead, so the
/// page mounts the bar on the phone alone.
class AppModeBar extends StatelessWidget {
  const AppModeBar({super.key});

  @override
  Widget build(BuildContext context) {
    if (!Platform.isAndroid) return const SizedBox.shrink();
    return AnimatedBuilder(
      animation: Listenable.merge([
        AndroidCore.mode,
        AndroidCore.appRoutingMode,
        AndroidCore.appBarMode,
        AndroidCore.selectedAppsCount,
      ]),
      builder: (context, _) {
        final l = AppLocalizations.of(context);
        final theme = Theme.of(context);
        final proxy = AndroidCore.mode.value == 'proxy';
        final routingOn =
            !proxy && AndroidCore.appRoutingMode.value == 'selected';
        final single = routingOn && AndroidCore.appBarMode.value == 'app';
        final count = AndroidCore.selectedAppsCount.value;
        final shape = BorderRadius.circular(999);

        Widget segment(
          String label,
          IconData icon,
          bool picked,
          VoidCallback onTap,
        ) {
          // The word stands whole: the icon rides above the label and the
          // label shrinks to the seat it has, never cut — the Persian words
          // ("برنامه‌های انتخابی") are longer than a quarter of the phone's
          // width, and a squeezed word is not the bar the original shows.
          return Expanded(
            child: InkWell(
              onTap: onTap,
              borderRadius: shape,
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 180),
                curve: Curves.easeOut,
                padding: const EdgeInsets.symmetric(vertical: 8),
                decoration: BoxDecoration(
                  color: picked
                      ? theme.colorScheme.secondaryContainer
                      : Colors.transparent,
                  borderRadius: shape,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(
                      icon,
                      size: 17,
                      color: picked
                          ? theme.colorScheme.onSecondaryContainer
                          : theme.colorScheme.onSurfaceVariant,
                    ),
                    const SizedBox(height: 3),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: FittedBox(
                        fit: BoxFit.scaleDown,
                        child: Text(
                          label,
                          maxLines: 1,
                          style: theme.textTheme.labelSmall?.copyWith(
                            fontWeight: FontWeight.w600,
                            color: picked
                                ? theme.colorScheme.onSecondaryContainer
                                : theme.colorScheme.onSurfaceVariant,
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          );
        }

        return Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                color: theme.colorScheme.surfaceContainerHighest
                    .withValues(alpha: 0.55),
                borderRadius: shape,
              ),
              child: Row(
                children: [
                  segment(
                    l.modeChosenApp,
                    Icons.smartphone_rounded,
                    single,
                    () => _choose(context, seat: 'app'),
                  ),
                  segment(
                    l.modeProxy,
                    Icons.code_rounded,
                    proxy,
                    () => _choose(context, seat: 'proxy'),
                  ),
                  segment(
                    l.modeAllApps,
                    Icons.public_rounded,
                    !proxy && !routingOn,
                    () => _choose(context, seat: 'all'),
                  ),
                  segment(
                    l.modeSelectedApps,
                    Icons.grid_view_rounded,
                    routingOn && !single,
                    () => _choose(context, seat: 'selected'),
                  ),
                ],
              ),
            ),
            // The chosen apps' own row, where the choice stands: the count
            // of the apps the tunnel takes (or the one chosen app's seat),
            // and a tap that opens their page. The picker keeps its own
            // count fresh, and the bar reads the same notifier.
            if (routingOn)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Center(
                  child: InkWell(
                    onTap: () => _openApps(context, single: single),
                    borderRadius: shape,
                    child: Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 7,
                      ),
                      decoration: BoxDecoration(
                        color: theme.colorScheme.secondaryContainer
                            .withValues(alpha: 0.45),
                        borderRadius: shape,
                      ),
                      child: Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.apps_rounded,
                            size: 14,
                            color: theme.colorScheme.onSecondaryContainer,
                          ),
                          const SizedBox(width: 6),
                          Flexible(
                            child: FittedBox(
                              fit: BoxFit.scaleDown,
                              child: Text(
                                single
                                    ? (count > 0
                                          ? l.selectedAppsCount('$count')
                                          : l.modeChosenAppPick)
                                    : (count > 0
                                          ? l.selectedAppsCount('$count')
                                          : l.bypassApps),
                                maxLines: 1,
                                style: theme.textTheme.labelSmall?.copyWith(
                                  fontWeight: FontWeight.w600,
                                  color: theme.colorScheme.onSecondaryContainer,
                                ),
                              ),
                            ),
                          ),
                          const SizedBox(width: 2),
                          Icon(
                            Icons.chevron_right_rounded,
                            size: 15,
                            color: theme.colorScheme.onSecondaryContainer,
                          ),
                        ],
                      ),
                    ),
                  ),
                ),
              ),
          ],
        );
      },
    );
  }

  /// One choice, one call each: the VPN modes first make sure the VPN
  /// itself stands (the proxy's apps keep their answer otherwise), then
  /// the routing follows, then the seat's word is kept. A mode the bar
  /// already carries is a tap on a standing pill — the picker opens,
  /// nothing says to the channel, no reconnect.
  Future<void> _choose(BuildContext context, {required String seat}) async {
    AppSounds.play(SoundCue.tap);
    if (seat == 'proxy') {
      if (AndroidCore.mode.value != 'proxy') {
        await runShowingErrors(context, () => AndroidCore.setMode('proxy'));
      }
      return;
    }
    if (seat == 'all') {
      if (AndroidCore.mode.value != 'vpn') {
        await runShowingErrors(context, () => AndroidCore.setMode('vpn'));
        if (!context.mounted) return;
      }
      if (AndroidCore.appRoutingMode.value != 'all') {
        await runShowingErrors(context, () => AndroidCore.setRoutingEnabled(false));
      }
      return;
    }
    // 'app' and 'selected': the routing stands on, the seat's word kept.
    if (AndroidCore.mode.value != 'vpn') {
      await runShowingErrors(context, () => AndroidCore.setMode('vpn'));
      if (!context.mounted) return;
    }
    if (AndroidCore.appRoutingMode.value != 'selected') {
      await runShowingErrors(context, () => AndroidCore.setRoutingEnabled(true));
      if (!context.mounted) return;
    }
    await AndroidCore.setAppBarMode(seat);
    if (seat == 'app' && context.mounted) {
      // The one chosen app's own picker opens at once: the seat is
      // standing, and the choice waits one tap away.
      await _openApps(context, single: true);
    }
  }

  /// The apps' own page: the choice of which packages the tunnel takes,
  /// bypassed or only-these, kept by the service and applied when the
  /// page closes. In the one chosen app's seat the include list stands
  /// alone, so a tap picks the one app the tunnel takes. The bar's
  /// notifiers follow the page's own writes.
  Future<void> _openApps(BuildContext context, {required bool single}) async {
    AppSounds.play(SoundCue.tap);
    await Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => BypassAppsPage(singleApp: single),
      ),
    );
  }
}
