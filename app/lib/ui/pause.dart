import 'dart:async';

import 'package:material_ui/material_ui.dart';

import '../core/core_controller.dart';
import '../l10n/app_localizations.dart';
import 'format.dart';
import 'sound.dart';
import 'widgets.dart' show runShowingErrors, StatusColors;

/// The tunnel's own hold, on the home pages: one small card that pauses
/// the connection for a window the user picks (15/30/60 minutes) and
/// puts it back when the window ends — the bank run, the local payment,
/// the app that will not cross the tunnel, without losing the session
/// the user had. While the pause runs, the card says so with a live
/// countdown, and one tap connects before the window is over.
///
/// The colors arrive from the page (the homes carry a palette each), so
/// the same card wears every design's ink.
class PauseCard extends StatefulWidget {
  const PauseCard({
    super.key,
    required this.core,
    required this.card,
    required this.border,
    required this.text,
    required this.muted,
    required this.accent,
  });

  final CoreController core;
  final Color card;
  final Color border;
  final Color text;
  final Color muted;
  final Color accent;

  @override
  State<PauseCard> createState() => _PauseCardState();
}

class _PauseCardState extends State<PauseCard> {
  /// The countdown's own beat: one tick a second while the pause runs,
  /// nothing while it does not — the timer is the only thing that
  /// repaints the card between the polls.
  Timer? _tick;

  @override
  void initState() {
    super.initState();
    widget.core.addListener(_rearm);
    _arm();
  }

  @override
  void didUpdateWidget(PauseCard old) {
    super.didUpdateWidget(old);
    _rearm();
  }

  @override
  void dispose() {
    widget.core.removeListener(_rearm);
    _tick?.cancel();
    super.dispose();
  }

  /// The timer follows the pause: a beat a second while the window runs,
  /// nothing when it does not.
  void _arm() {
    _tick?.cancel();
    _tick = null;
    if (widget.core.paused) {
      _tick = Timer.periodic(const Duration(seconds: 1), (_) {
        if (mounted) setState(() {});
      });
    }
  }

  /// The pause's state read again — the controller's own notifications
  /// arm the beat, and the card repaints, so the state never lags a poll.
  void _rearm() {
    _arm();
    if (mounted) setState(() {});
  }

  Future<void> _pauseFor(BuildContext context, Duration d) async {
    AppSounds.play(SoundCue.tap);
    await runShowingErrors(context, () => widget.core.pauseFor(d));
  }

  Future<void> _resume(BuildContext context) async {
    AppSounds.play(SoundCue.tap);
    await runShowingErrors(context, () => widget.core.resumeNow());
  }

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final end = widget.core.pauseEnd;
    final paused = widget.core.paused;
    final remaining = end?.difference(DateTime.now());

    if (paused && remaining != null) {
      // The pause's own word: what holds, and when it lets go — the
      // countdown walks while the window runs.
      return _frame(
        wash: StatusColors.busy.withValues(alpha: 0.10),
        edge: StatusColors.busy.withValues(alpha: 0.35),
        child: Row(
          children: [
            _icon(icon: Icons.pause_circle_outline_rounded, tint: StatusColors.busy),
            const SizedBox(width: 12),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l.pausedTitle,
                    style: TextStyle(
                      color: widget.text,
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                  const SizedBox(height: 2),
                  Text(
                    l.pausedResumeHint(formatDuration(l, remaining)),
                    style: TextStyle(color: widget.muted, fontSize: 12),
                  ),
                ],
              ),
            ),
            const SizedBox(width: 8),
            _action(
              label: l.resumeNow,
              filled: true,
              onTap: () => _resume(context),
            ),
          ],
        ),
      );
    }

    // The three windows: one tap each. The tunnel hangs up at once and
    // comes back by itself when the picked window ends.
    return _frame(
      wash: widget.card,
      edge: widget.border,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              _icon(icon: Icons.pause_presentation_rounded, tint: widget.accent),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      l.pauseTitle,
                      style: TextStyle(
                        color: widget.text,
                        fontSize: 13.5,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 2),
                    Text(
                      l.pauseHint,
                      style: TextStyle(color: widget.muted, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ],
          ),
          const SizedBox(height: 10),
          Row(
            children: [
              for (final (i, minutes) in const [15, 30, 60].indexed) ...[
                if (i > 0) const SizedBox(width: 8),
                Expanded(
                  child: _action(
                    label: l.pauseMinutes(minutes),
                    filled: false,
                    onTap: () => _pauseFor(context, Duration(minutes: minutes)),
                  ),
                ),
              ],
            ],
          ),
        ],
      ),
    );
  }

  Widget _frame({
    required Color wash,
    required Color edge,
    required Widget child,
  }) => Container(
    padding: const EdgeInsets.all(12),
    decoration: BoxDecoration(
      color: wash,
      borderRadius: BorderRadius.circular(14),
      border: Border.all(color: edge),
    ),
    child: child,
  );

  Widget _icon({required IconData icon, required Color tint}) => Container(
    width: 34,
    height: 34,
    decoration: BoxDecoration(
      color: tint.withValues(alpha: 0.14),
      shape: BoxShape.circle,
    ),
    child: Icon(icon, size: 19, color: tint),
  );

  Widget _action({
    required String label,
    required bool filled,
    required VoidCallback onTap,
  }) => Material(
    color: filled ? widget.accent.withValues(alpha: 0.16) : Colors.transparent,
    shape: StadiumBorder(
      side: BorderSide(color: filled ? widget.accent.withValues(alpha: 0.45) : widget.border),
    ),
    clipBehavior: Clip.antiAlias,
    child: InkWell(
      onTap: onTap,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
        child: Text(
          label,
          textAlign: TextAlign.center,
          maxLines: 1,
          overflow: TextOverflow.ellipsis,
          style: TextStyle(
            color: filled ? widget.accent : widget.text,
            fontSize: 12.5,
            fontWeight: FontWeight.w700,
          ),
        ),
      ),
    ),
  );
}

/// The data limit's heads-up: one soft row on the home pages that says
/// the session walked past 85% of its limit — while there is still time
/// to decide, before the stop itself comes and says the rest.
class DataLimitNotice extends StatelessWidget {
  const DataLimitNotice({
    super.key,
    required this.core,
    required this.card,
    required this.border,
    required this.text,
    required this.muted,
  });

  final CoreController core;
  final Color card;
  final Color border;
  final Color text;
  final Color muted;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: card,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: border),
      ),
      child: Row(
        children: [
          Container(
            width: 34,
            height: 34,
            decoration: BoxDecoration(
              color: StatusColors.busy.withValues(alpha: 0.14),
              shape: BoxShape.circle,
            ),
            child: Icon(
              Icons.data_usage_rounded,
              size: 19,
              color: StatusColors.busy,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  l.dataLimitClose,
                  style: TextStyle(
                    color: text,
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                  ),
                ),
                const SizedBox(height: 2),
                Text(
                  l.dataLimitCloseHint(core.dataLimitPercent),
                  style: TextStyle(color: muted, fontSize: 12),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
