import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../core/core_api.dart' show CoreApiException, CoreUnavailable;
import '../core/core_controller.dart';
import '../l10n/app_localizations.dart';
import 'sound.dart' show AppSounds, SoundCue;
import 'widgets.dart' show describeProblem;
import 'xray_page.dart';

/// The engine's own choice, on the home page: which engine carries the
/// connection — Mozilla's relay, or the user's own servers — picked before
/// the connect button is pressed, with the details under the switch (the
/// relay's word, or the servers' count and the one the engine rides). The
/// same widget every home carries: the phone's card homes wrap it in their
/// own card, the ur drawer in its tinted box, so the choice stands in every
/// design at the same place — under the connect control.
///
/// A tap anywhere but the switch opens the X-ray page, where the servers
/// live: the subscriptions, the pasted links, the pings, the real-traffic
/// probe.
class EngineChoiceContent extends StatefulWidget {
  const EngineChoiceContent({super.key, required this.core});

  final CoreController core;

  @override
  State<EngineChoiceContent> createState() => _EngineChoiceContentState();
}

class _EngineChoiceContentState extends State<EngineChoiceContent> {
  Map<String, Object?>? _state;
  Timer? _timer;
  bool _busy = false;
  String _error = '';

  @override
  void initState() {
    super.initState();
    _read();
    // The home page's own pace: a slower read than the X-ray page's, the
    // card's words are a choice's echo, not a live meter.
    _timer = Timer.periodic(const Duration(seconds: 8), (_) => _read());
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  String _words(AppLocalizations l, Object error) {
    if (error is CoreUnavailable) return describeProblem(l, error);
    if (error is CoreApiException) return error.message;
    return '$error';
  }

  Future<void> _read() async {
    try {
      final state = await widget.core.call((api) => api.publicState());
      if (!mounted) return;
      setState(() {
        _state = state;
        _error = '';
      });
    } catch (_) {
      // The card keeps its last words; the core's absence is the home
      // page's problem boxes' business, not this card's.
    }
  }

  Future<void> _engine(String name) async {
    final l = AppLocalizations.of(context);
    setState(() {
      _busy = true;
      _error = '';
    });
    try {
      final state = await widget.core.call((api) => api.publicEngine(name));
      if (!mounted) return;
      setState(() => _state = state);
    } catch (e) {
      if (mounted) setState(() => _error = _words(l, e));
    } finally {
      if (mounted) setState(() => _busy = false);
    }
  }

  void _open() {
    AppSounds.play(SoundCue.tap);
    Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => XrayPage(core: widget.core)),
    );
  }

  List<Map> _servers() {
    final servers = _state?['servers'];
    if (servers is! List) return const [];
    return [for (final s in servers) if (s is Map) s];
  }

  /// The server the engine rides: the user's pick by its ID, else the
  /// fastest's word — the pick's own name for the details line.
  String? _pickedName() {
    final state = _state;
    if (state == null) return null;
    final id = '${state['selected'] ?? ''}';
    if (id.isEmpty) return null;
    for (final s in _servers()) {
      if ('${s['id'] ?? ''}' == id) return '${s['name'] ?? id}';
    }
    return null;
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final theme = Theme.of(context);
    final engine = '${_state?['engine'] ?? 'firefox'}';
    final servers = _servers();
    final detail = engine == 'public'
        ? (servers.isEmpty
              ? l.engineChoicePublicEmpty
              : () {
                  final base = l.engineChoicePublicDetail(servers.length);
                  final picked = _pickedName();
                  return picked == null
                      ? '$base ${l.engineChoiceAutoPick}'
                      : '$base · ${l.engineChoiceActiveServer(picked)}';
                }())
        : l.engineChoiceFirefoxDetail;
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTap: _open,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Icon(Icons.tune_rounded, size: 18, color: theme.colorScheme.primary),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  l.engineChoiceTitle,
                  style: theme.textTheme.titleMedium,
                ),
              ),
              Icon(
                Icons.chevron_right_rounded,
                size: 20,
                color: theme.colorScheme.onSurfaceVariant,
              ),
            ],
          ),
          const SizedBox(height: 10),
          SegmentedButton<String>(
            segments: [
              ButtonSegment(
                value: 'firefox',
                icon: const Icon(Icons.cloud_outlined, size: 18),
                label: Text(l.pubEngineFirefox),
              ),
              ButtonSegment(
                value: 'public',
                icon: const Icon(Icons.public_rounded, size: 18),
                label: Text(l.pubEnginePublic),
              ),
            ],
            selected: {engine},
            onSelectionChanged: _busy
                ? null
                : (names) => _engine(names.first),
          ),
          const SizedBox(height: 8),
          Text(
            detail,
            style: theme.textTheme.bodySmall?.copyWith(
              color: theme.colorScheme.onSurfaceVariant,
            ),
          ),
          if (_error.isNotEmpty) ...[
            const SizedBox(height: 6),
            Text(
              _error,
              style: theme.textTheme.bodySmall?.copyWith(
                color: theme.colorScheme.error,
              ),
            ),
          ],
        ],
      ),
    );
  }
}
