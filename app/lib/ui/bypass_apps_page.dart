import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

import '../core/android_core.dart';
import '../core/iranian_apps.dart';
import '../l10n/app_localizations.dart';
import 'format.dart';
import 'widgets.dart';

/// Android, per-app proxy (v2rayN's words): bypass the selected apps, or
/// proxy only the selected apps. The routing region's list (Iran's banks,
/// messengers, and the like) is a suggestion: checked at first, and again
/// with "Suggested apps", never forced. The apps without a launcher icon
/// (mostly the system's) show on request, or when chosen. The choice is
/// kept by the app (CoreService.kt) and applied when the page closes.
class BypassAppsPage extends StatefulWidget {
  const BypassAppsPage({super.key, this.region, this.singleApp = false});

  /// The routing region's name while routing on; its apps are marked.
  final String? region;

  /// The one chosen app's own seat: the include list stands alone, a tap
  /// picks the one app the tunnel takes, and the page closes on the pick.
  final bool singleApp;

  @override
  State<BypassAppsPage> createState() => _BypassAppsPageState();
}

class _BypassAppsPageState extends State<BypassAppsPage> {
  /// The system's apps are listed too; kept while the app runs.
  static bool _showSystem = false;

  List<InstalledApp>? _apps;
  AppRouting? _routing;

  /// The choice when the page opened, to know whether to apply it.
  String _initial = '';
  String _query = '';
  final Map<String, Future<Uint8List?>> _icons = {};

  @override
  void initState() {
    super.initState();
    _load();
  }

  Future<void> _load() async {
    final apps = await AndroidCore.installedApps();
    final routing = await AndroidCore.appRouting();
    if (!mounted) return;
    if (widget.singleApp) routing.onlyChosen = true;
    setState(() {
      _routing = routing;
      _initial = routing.key;
      _apps = apps;
      _sort();
    });
  }

  /// The checked apps first, then by name.
  void _sort() {
    final r = _routing!;
    _apps!.sort((a, b) {
      final ca = r.checked(a.package), cb = r.checked(b.package);
      if (ca != cb) return ca ? -1 : 1;
      return a.label.toLowerCase().compareTo(b.label.toLowerCase());
    });
  }

  void _save() => AndroidCore.setAppRouting(_routing!, apply: false);

  void _notify(String message) {
    ScaffoldMessenger.of(context)
      ..hideCurrentSnackBar()
      ..showSnackBar(
        SnackBar(content: Text(message), behavior: SnackBarBehavior.floating),
      );
  }

  Future<void> _importApps() async {
    final routing = _routing!;
    final l = AppLocalizations.of(context);
    final String? text;
    try {
      text = (await Clipboard.getData(Clipboard.kTextPlain))?.text;
    } on PlatformException {
      if (mounted) _notify(l.appClipboardUnavailable);
      return;
    }
    if (!mounted) return;

    final installed = _apps!.map((app) => app.package).toSet();
    final packages = (text ?? '')
        .split(RegExp(r'[\r\n,]'))
        .map((package) => package.trim())
        .where(installed.contains)
        .toSet();
    if (packages.isEmpty) {
      _notify(l.appClipboardNoMatches);
      return;
    }

    final merge = await showDialog<bool>(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l.appClipboardImport),
        content: Text(l.appClipboardImportPrompt(packages.length)),
        actions: [
          TextButton(
            onPressed: () => Navigator.of(context).pop(),
            child: Text(l.cancel),
          ),
          TextButton(
            onPressed: () => Navigator.of(context).pop(false),
            child: Text(l.appClipboardReplace),
          ),
          FilledButton(
            onPressed: () => Navigator.of(context).pop(true),
            child: Text(l.appClipboardMerge),
          ),
        ],
      ),
    );
    if (!mounted || merge == null) return;
    setState(() {
      routing.importPackages(packages, merge: merge);
      _sort();
    });
    _save();
    _notify(l.appClipboardImported(packages.length));
  }

  /// The Iranian apps the phone carries, found by themselves
  /// (IranianApps): the region's own list, the packages under Iran's
  /// .ir, the known services' names, and the Persian-named apps. The
  /// found ones stand in a dialog of their own, every one checked — the
  /// choice the user keeps lands in the current mode's set, saved like
  /// any hand-ticked row.
  Future<void> _autoSelectIranian() async {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final routing = _routing!;
    final found = IranianApps.detect(_apps!, suggested: routing.suggested).toList();
    if (found.isEmpty) {
      _notify(l.autoSelectNone);
      return;
    }
    final byPackage = {for (final a in _apps!) a.package: a};
    final picked = {for (final package in found) package};
    final ok = await showDialog<bool>(
      context: context,
      builder: (context) => StatefulBuilder(
        builder: (context, setDialogState) => AlertDialog(
          title: Row(
            children: [
              const Icon(Icons.auto_fix_high_rounded),
              const SizedBox(width: 10),
              Expanded(child: Text(l.autoSelectTitle)),
            ],
          ),
          content: SizedBox(
            width: 360,
            child: Column(
              mainAxisSize: MainAxisSize.min,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.autoSelectExplain,
                  style: theme.textTheme.bodySmall?.copyWith(
                    color: theme.colorScheme.onSurfaceVariant,
                  ),
                ),
                const SizedBox(height: 8),
                ConstrainedBox(
                  constraints: const BoxConstraints(maxHeight: 340),
                  child: ListView.builder(
                    shrinkWrap: true,
                    itemCount: found.length,
                    itemBuilder: (context, i) {
                      final package = found[i];
                      final app = byPackage[package];
                      return CheckboxListTile(
                        dense: true,
                        value: picked.contains(package),
                        onChanged: (v) => setDialogState(() {
                          if (v ?? false) {
                            picked.add(package);
                          } else {
                            picked.remove(package);
                          }
                        }),
                        title: Text(app?.label ?? package),
                        subtitle: Text(package),
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          actions: [
            TextButton(
              onPressed: () => Navigator.of(context).pop(),
              child: Text(l.cancel),
            ),
            FilledButton(
              onPressed:
                  picked.isEmpty ? null : () => Navigator.of(context).pop(true),
              child: Text(l.autoSelectConfirm(picked.length)),
            ),
          ],
        ),
      ),
    );
    if (!mounted || ok != true) return;
    setState(() {
      for (final package in picked) {
        routing.toggle(package, true);
      }
      _sort();
    });
    _save();
    showToast(
      context,
      l.autoSelectSelected(picked.length),
      mark: ToastMark.check,
    );
  }

  Future<void> _exportApps() async {
    final packages = _routing!.chosenPackages;
    final l = AppLocalizations.of(context);
    try {
      await Clipboard.setData(ClipboardData(text: packages.join('\n')));
    } on PlatformException {
      if (mounted) _notify(l.appClipboardUnavailable);
      return;
    }
    if (mounted) _notify(l.appClipboardExported(packages.length));
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final routing = _routing;
    final q = foldForSearch(_query);
    final apps = [
      for (final a in _apps ?? const <InstalledApp>[])
        if ((a.launcher || _showSystem || routing!.checked(a.package)) &&
            (q.isEmpty ||
                foldForSearch(a.label).contains(q) ||
                foldForSearch(a.package).contains(q)))
          a,
    ];
    return PopScope(
      onPopInvokedWithResult: (didPop, _) {
        // Applied once: the VPN is set up again with the new choice.
        if (didPop && routing != null && routing.key != _initial) {
          AndroidCore.setAppRouting(routing, apply: true);
          AndroidCore.setRoutingEnabled(true);
          AndroidCore.appRoutingMode.value = 'selected';
          AndroidCore.selectedAppsCount.value = routing.chosenCount;
        }
      },
      child: Scaffold(
        appBar: AppBar(
          title: Text(l.bypassApps),
          actions: [
            PopupMenuButton<void>(
              itemBuilder: (context) => [
                checkMenuItem(
                  label: l.showSystemApps,
                  checked: _showSystem,
                  onTap: () => setState(() => _showSystem = !_showSystem),
                ),
                const PopupMenuDivider(),
                PopupMenuItem<void>(
                  enabled: routing != null,
                  onTap: _importApps,
                  child: Text(l.appClipboardImport),
                ),
                PopupMenuItem<void>(
                  enabled: (routing?.chosenCount ?? 0) > 0,
                  onTap: _exportApps,
                  child: Text(l.appClipboardExport),
                ),
              ],
            ),
          ],
        ),
        body: routing == null || _apps == null
            ? const Center(child: CircularProgressIndicator())
            : ListView.builder(
                itemCount: apps.length + 1,
                itemBuilder: (context, i) {
                  if (i == 0) {
                    return Padding(
                      padding: const EdgeInsets.fromLTRB(16, 8, 16, 8),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          if (widget.singleApp) ...[
                            Text(
                              l.modeChosenAppHint,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          ] else ...[
                            SegmentedButton<bool>(
                              showSelectedIcon: false,
                              segments: [
                                ButtonSegment(
                                  value: false,
                                  label: Text(l.appModeExclude),
                                ),
                                ButtonSegment(
                                  value: true,
                                  label: Text(l.appModeInclude),
                                ),
                              ],
                              selected: {routing.onlyChosen},
                              onSelectionChanged: (v) {
                                setState(() {
                                  routing.onlyChosen = v.first;
                                  _sort();
                                });
                                _save();
                              },
                            ),
                          ],
                          const SizedBox(height: 10),
                          if (!widget.singleApp)
                            Text(
                              routing.onlyChosen
                                  ? l.appModeIncludeHint
                                  : l.appModeExcludeHint,
                              style: theme.textTheme.bodySmall?.copyWith(
                                color: theme.colorScheme.onSurfaceVariant,
                              ),
                            ),
                          const SizedBox(height: 8),
                          // The auto-select first — the phone's own
                          // Iranian apps found offline and offered whole;
                          // the region's own list, when the core carries
                          // one, keeps its place beside it.
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: [
                              OutlinedButton.icon(
                                onPressed: _autoSelectIranian,
                                icon: const Icon(Icons.auto_fix_high_rounded),
                                label: Text(l.autoSelectApps),
                              ),
                              if (!routing.onlyChosen &&
                                  routing.suggested.isNotEmpty)
                                OutlinedButton.icon(
                                  onPressed: () {
                                    final added = routing.checkSuggested(
                                      _apps!.map((a) => a.package),
                                    );
                                    setState(_sort);
                                    _save();
                                    showToast(
                                      context,
                                      l.suggestedAdded(added),
                                      mark: ToastMark.check,
                                    );
                                  },
                                  icon: const Icon(Icons.auto_awesome_rounded),
                                  label: Text(l.suggestedApps),
                                ),
                            ],
                          ),
                          const SizedBox(height: 12),
                          TextField(
                            decoration: InputDecoration(
                              isDense: true,
                              prefixIcon: const Icon(Icons.search_rounded),
                              hintText: l.search,
                              border: const OutlineInputBorder(),
                            ),
                            onChanged: (v) => setState(() => _query = v),
                          ),
                        ],
                      ),
                    );
                  }
                  final app = apps[i - 1];
                  final onList =
                      widget.region != null &&
                      routing.suggested.contains(app.package);
                  final icon = _icons.putIfAbsent(
                    app.package,
                    () => AndroidCore.appIcon(app.package),
                  );
                  return CheckboxListTile(
                    value: routing.checked(app.package),
                    onChanged: (v) {
                      if (widget.singleApp && (v ?? false)) {
                        // The one chosen app's seat: the pick replaces the
                        // list, and the page closes on it.
                        routing.importPackages({app.package}, merge: false);
                        _save();
                        if (context.mounted) Navigator.of(context).pop();
                        return;
                      }
                      setState(() => routing.toggle(app.package, v ?? false));
                      _save();
                    },
                    secondary: SizedBox.square(
                      dimension: 40,
                      child: FutureBuilder<Uint8List?>(
                        future: icon,
                        builder: (context, snap) => snap.data == null
                            ? const Icon(Icons.android_rounded)
                            : Image.memory(snap.data!, gaplessPlayback: true),
                      ),
                    ),
                    title: Text(app.label),
                    subtitle: Text(
                      onList ? l.fromRegionList(widget.region!) : app.package,
                      style: theme.textTheme.bodySmall?.copyWith(
                        color: onList ? theme.colorScheme.primary : null,
                      ),
                    ),
                  );
                },
              ),
      ),
    );
  }
}
