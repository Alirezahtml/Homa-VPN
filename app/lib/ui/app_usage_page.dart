import 'package:material_ui/material_ui.dart';

import '../core/android_core.dart';
import '../core/speed_test.dart';
import '../l10n/app_localizations.dart';
import 'format.dart';
import 'widgets.dart' show typefacesOf;

/// Android: what each app's traffic was, the system's own accounting (the
/// VPN's carried bytes already attributed to the app that made them), for
/// the last day, week, or month. The system keeps the numbers; the app
/// only reads them, and Usage access is the user's to grant.
class AppUsagePage extends StatefulWidget {
  const AppUsagePage({super.key});

  @override
  State<AppUsagePage> createState() => _AppUsagePageState();
}

class _AppUsagePageState extends State<AppUsagePage>
    with WidgetsBindingObserver {
  int _days = 1;
  UsageApps? _usage;

  @override
  void initState() {
    super.initState();
    WidgetsBinding.instance.addObserver(this);
    _load();
  }

  @override
  void dispose() {
    WidgetsBinding.instance.removeObserver(this);
    super.dispose();
  }

  /// The grant's answer comes from the system's own page: the app sits
  /// behind it while the user decides, so the moment that matters is the
  /// return — the grant and the numbers are read again when the app comes
  /// back to the front, and the list appears the moment access exists.
  /// (The old read waited 400 ms after the tap — while the user stood in
  /// the system's settings — so an access already granted kept showing the
  /// grant screen until the page was closed and opened again.)
  @override
  void didChangeAppLifecycleState(AppLifecycleState state) {
    if (state == AppLifecycleState.resumed) _load();
  }

  Future<void> _load() async {
    final usage = await AndroidCore.usageApps(_days);
    if (!mounted) return;
    setState(() => _usage = usage);
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final usage = _usage;
    return Scaffold(
      appBar: AppBar(
        title: Text(l.usageTitle),
        actions: [
          PopupMenuButton<int>(
            onSelected: (days) {
              setState(() => _days = days);
              _load();
            },
            itemBuilder: (context) => [
              PopupMenuItem(value: 1, child: Text(l.usageToday)),
              PopupMenuItem(value: 7, child: Text(l.usageWeek)),
              PopupMenuItem(value: 30, child: Text(l.usageMonth)),
            ],
          ),
        ],
      ),
      body: usage == null
          ? const Center(child: CircularProgressIndicator())
          : !usage.granted
          ? _grant(context, l)
          : usage.apps.isEmpty
          ? Center(child: Text(l.usageEmpty, style: theme.textTheme.bodyMedium))
          : _list(context, l, usage),
    );
  }

  /// The period's own words: the summary names the window the numbers
  /// stand in.
  String _periodName(AppLocalizations l) => switch (_days) {
    7 => l.usageWeek,
    30 => l.usageMonth,
    _ => l.usageToday,
  };

  Widget _list(BuildContext context, AppLocalizations l, UsageApps usage) {
    final theme = Theme.of(context);
    final total = usage.apps.fold<int>(0, (sum, a) => sum + a.bytes);
    return ListView(
      padding: const EdgeInsets.fromLTRB(16, 12, 16, 20),
      children: [
        // The summary: the window's whole traffic, its app count and the
        // window's own name — the page answers "how much, by whom, when"
        // before the rows begin.
        Container(
          padding: const EdgeInsets.all(16),
          decoration: BoxDecoration(
            color: theme.colorScheme.surfaceContainerHighest.withValues(
              alpha: 0.45,
            ),
            borderRadius: BorderRadius.circular(16),
            border: Border.all(
              color: theme.colorScheme.outlineVariant.withValues(alpha: 0.45),
            ),
          ),
          child: Row(
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      '${l.usageTotal} · ${_periodName(l)}',
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: theme.colorScheme.onSurfaceVariant,
                      ),
                    ),
                    const SizedBox(height: 6),
                    Text(
                      formatBytes(total),
                      style: theme.textTheme.headlineSmall?.copyWith(
                        fontFamily: typefacesOf(context).display,
                        fontFamilyFallback: typefacesOf(context).displayFallback,
                        fontFeatures: const [FontFeature.tabularFigures()],
                        fontWeight: FontWeight.w700,
                      ),
                      textDirection: TextDirection.ltr,
                    ),
                  ],
                ),
              ),
              const SizedBox(width: 12),
              Text(
                l.usageAppsCount(usage.apps.length),
                style: theme.textTheme.bodySmall?.copyWith(
                  color: theme.colorScheme.onSurfaceVariant,
                ),
              ),
            ],
          ),
        ),
        const SizedBox(height: 12),
        for (final (i, app) in usage.apps.indexed)
          _AppRow(
            app: app,
            rank: i + 1,
            share: total > 0 ? (app.bytes / total).clamp(0.0, 1.0) : 0.0,
          ),
      ],
    );
  }

  /// The grant's own room: Android keeps the Usage access toggle behind
  /// two doors — the restricted-settings shield it puts on apps
  /// installed outside a store, and the toggle itself. The page walks
  /// the user through both steps with the system's own doors a tap away,
  /// and reads the grant again the moment the app comes back to the
  /// front (the resumed lifecycle beat above).
  Widget _grant(BuildContext context, AppLocalizations l) {
    final theme = Theme.of(context);
    final muted = theme.textTheme.bodySmall?.copyWith(
      color: theme.colorScheme.onSurfaceVariant,
    );
    Future<void> after(Future<bool> Function() open) async {
      await open();
      // The user stands in the system's own pages; the resumed lifecycle
      // beat re-reads the grant. This read stays for the case the system
      // page closed itself under them.
      if (!mounted) return;
      await Future<void>.delayed(const Duration(milliseconds: 400));
      _load();
    }

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 16, 20, 24),
      children: [
        Icon(
          Icons.admin_panel_settings_outlined,
          size: 44,
          color: theme.colorScheme.onSurfaceVariant,
        ),
        const SizedBox(height: 16),
        Text(
          l.usageGrantHint,
          textAlign: TextAlign.center,
          style: theme.textTheme.bodyMedium,
        ),
        const SizedBox(height: 20),
        _GrantStep(
          number: 1,
          title: l.usageRestrictedStepTitle,
          body: l.usageRestrictedStepBody,
          button: l.usageOpenAppInfo,
          icon: Icons.shield_outlined,
          onTap: () => after(AndroidCore.openAppInfo),
        ),
        const SizedBox(height: 12),
        _GrantStep(
          number: 2,
          title: l.usageAccessStepTitle,
          body: l.usageAccessStepBody,
          button: l.usageGrant,
          icon: Icons.data_usage_rounded,
          onTap: () => after(AndroidCore.openUsageAccess),
        ),
        const SizedBox(height: 12),
        Text(
          l.usageGrantReturn,
          textAlign: TextAlign.center,
          style: muted,
        ),
      ],
    );
  }
}

/// One step of the grant's walk: its number in a badge, the title, the
/// body that says what Android does, and the door the step opens — the
/// whole width, so a long label never squeezes the words beside it.
class _GrantStep extends StatelessWidget {
  const _GrantStep({
    required this.number,
    required this.title,
    required this.body,
    required this.button,
    required this.icon,
    required this.onTap,
  });

  final int number;
  final String title;
  final String body;
  final String button;
  final IconData icon;
  final Future<void> Function() onTap;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest.withValues(
          alpha: 0.45,
        ),
        borderRadius: BorderRadius.circular(16),
        border: Border.all(
          color: theme.colorScheme.outlineVariant.withValues(alpha: 0.45),
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 26,
                height: 26,
                alignment: Alignment.center,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: theme.colorScheme.primary.withValues(alpha: 0.14),
                ),
                child: Text(
                  '$number',
                  style: theme.textTheme.labelLarge?.copyWith(
                    color: theme.colorScheme.primary,
                    fontWeight: FontWeight.w700,
                    fontFeatures: const [FontFeature.tabularFigures()],
                  ),
                  textDirection: TextDirection.ltr,
                ),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Text(
                  title,
                  style: theme.textTheme.titleSmall,
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          Text(
            body,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
              height: 1.5,
            ),
          ),
          const SizedBox(height: 14),
          SizedBox(
            width: double.infinity,
            child: FilledButton.icon(
              onPressed: () => onTap(),
              icon: Icon(icon, size: 18),
              label: Text(button),
            ),
          ),
        ],
      ),
    );
  }
}

/// One app's row: its place in the period, its name and package, its
/// share of the window's traffic as a thin bar that grows in, and the
/// bytes in the display's own voice.
class _AppRow extends StatelessWidget {
  const _AppRow({
    required this.app,
    required this.rank,
    required this.share,
  });

  final UsageApp app;
  final int rank;
  final double share;

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final typefaces = typefacesOf(context);
    return Container(
      margin: const EdgeInsets.only(bottom: 8),
      padding: const EdgeInsets.fromLTRB(12, 12, 14, 12),
      decoration: BoxDecoration(
        color: theme.colorScheme.surfaceContainerHighest.withValues(alpha: 0.3),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(
          color: theme.colorScheme.outlineVariant.withValues(alpha: 0.35),
        ),
      ),
      child: Row(
        children: [
          // The rank: the period's heaviest carriers read at a glance.
          SizedBox(
            width: 24,
            child: Text(
              '$rank',
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.onSurfaceVariant,
                fontWeight: FontWeight.w700,
                fontFeatures: const [FontFeature.tabularFigures()],
              ),
              textDirection: TextDirection.ltr,
            ),
          ),
          const SizedBox(width: 10),
          CircleAvatar(
            radius: 19,
            backgroundColor: theme.colorScheme.primary.withValues(alpha: 0.14),
            child: Icon(
              Icons.apps_rounded,
              size: 20,
              color: theme.colorScheme.primary,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  // the app's own name and package read whole
                  app.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.titleSmall,
                ),
                const SizedBox(height: 2),
                Text(
                  app.pkg,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                    fontSize: 11,
                  ),
                  textDirection: TextDirection.ltr,
                ),
                const SizedBox(height: 8),
                // The share bar: the app's own slice of the window's
                // traffic, growing in softly when the row arrives.
                ClipRRect(
                  borderRadius: BorderRadius.circular(2),
                  child: SizedBox(
                    height: 3,
                    child: TweenAnimationBuilder<double>(
                      tween: Tween(end: share),
                      duration: const Duration(milliseconds: 520),
                      curve: Curves.easeOutCubic,
                      builder: (context, t, _) => FractionallySizedBox(
                        alignment: AlignmentDirectional.centerStart,
                        widthFactor: t.clamp(0.0, 1.0),
                        child: Container(
                          decoration: BoxDecoration(
                            borderRadius: BorderRadius.circular(2),
                            color: theme.colorScheme.primary.withValues(
                              alpha: 0.75,
                            ),
                          ),
                        ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(width: 12),
          Text(
            formatBytes(app.bytes),
            style: theme.textTheme.titleSmall?.copyWith(
              fontFeatures: const [FontFeature.tabularFigures()],
              fontFamily: typefaces.display,
              fontFamilyFallback: typefaces.displayFallback,
            ),
            textDirection: TextDirection.ltr,
          ),
        ],
      ),
    );
  }
}
