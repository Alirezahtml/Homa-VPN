import 'dart:io' show Platform;

import 'package:material_ui/material_ui.dart';

import '../core/android_core.dart';
import '../l10n/app_localizations.dart';
import 'bypass_apps_page.dart';
import 'sound.dart' show AppSounds, SoundCue;
import 'widgets.dart' show runShowingErrors;

/// The phone's own door on the home page: which apps the tunnel takes —
/// every app on the phone, only the chosen ones, or none of them (the
/// local proxy alone, where the apps set up by hand find it). The same
/// pill every design's home carries under the connect control, and under
/// it the chosen apps' count, a tap on the count walking to the apps' own
/// page — the original's words and order: all apps, selected apps, proxy.
///
/// The bar listens to the three notifiers [AndroidCore] keeps, so it
/// never polls: a change from the settings or the apps' page lands here
/// the moment it happens. A computer has its modes by name instead, so
/// the page mounts the bar on the phone alone.
class AppModeBar extends StatelessWidget {
  const AppModeBar({super.key});

  @override
  Widget build(BuildContext context) {
    if (!Platform.isAndroid) return const SizedBox.shrink();
    return AnimatedBuilder(
      animation: Listenable.merge([
        AndroidCore.mode,
        AndroidCore.appRoutingMode,
        AndroidCore.selectedAppsCount,
      ]),
      builder: (context, _) {
        final l = AppLocalizations.of(context);
        final theme = Theme.of(context);
        final proxy = AndroidCore.mode.value == 'proxy';
        final selected =
            !proxy && AndroidCore.appRoutingMode.value == 'selected';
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
          // ("برنامه‌های انتخابی") are longer than a third of the phone's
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
                      padding: const EdgeInsets.symmetric(horizontal: 6),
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
                    l.modeAllApps,
                    Icons.public_rounded,
                    !proxy && !selected,
                    () => _choose(
                      context,
                      proxy: false,
                      selected: false,
                    ),
                  ),
                  segment(
                    l.modeSelectedApps,
                    Icons.grid_view_rounded,
                    selected,
                    () => _choose(
                      context,
                      proxy: false,
                      selected: true,
                    ),
                  ),
                  segment(
                    l.modeProxy,
                    Icons.code_rounded,
                    proxy,
                    () => _choose(
                      context,
                      proxy: true,
                      selected: false,
                    ),
                  ),
                ],
              ),
            ),
            // The chosen apps' own row, where the choice stands: the
            // count of the apps the tunnel takes, and a tap that opens
            // their page. The picker keeps its own count fresh, and the
            // bar reads the same notifier — nothing more to wire.
            if (selected)
              Padding(
                padding: const EdgeInsets.only(top: 8),
                child: Center(
                  child: InkWell(
                    onTap: () => _openApps(context),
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
                                count > 0
                                    ? l.selectedAppsCount('$count')
                                    : l.bypassApps,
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
  /// the routing follows. A mode the bar already carries is a tap on a
  /// standing pill — nothing to say to the channel, no reconnect.
  Future<void> _choose(
    BuildContext context, {
    required bool proxy,
    required bool selected,
  }) async {
    AppSounds.play(SoundCue.tap);
    final wantProxy = proxy;
    final wantRouting = selected;
    if (AndroidCore.mode.value == (wantProxy ? 'proxy' : 'vpn') &&
        AndroidCore.appRoutingMode.value ==
            (wantRouting ? 'selected' : 'all')) {
      return;
    }
    final mode = wantProxy ? 'proxy' : 'vpn';
    if (AndroidCore.mode.value != mode) {
      await runShowingErrors(context, () => AndroidCore.setMode(mode));
      if (!context.mounted) return;
    }
    if (AndroidCore.appRoutingMode.value != (wantRouting ? 'selected' : 'all')) {
      await runShowingErrors(
        context,
        () => AndroidCore.setRoutingEnabled(wantRouting),
      );
    }
  }

  /// The apps' own page: the choice of which packages the tunnel takes,
  /// bypassed or only-these, kept by the service and applied when the
  /// page closes. The bar's notifiers follow the page's own writes.
  Future<void> _openApps(BuildContext context) async {
    AppSounds.play(SoundCue.tap);
    await Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => const BypassAppsPage()),
    );
  }
}
