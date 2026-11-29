import 'dart:math' as math;

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';

/// URnetwork's own widgets, ported as they ship.
///
/// The values are the original's: the switch is a 36×20 track with a 2 dp
/// stroke and a 6 dp thumb, the labels walk in with the app-wide entrance,
/// and every press answers with the soft bounce. The navigation is the
/// classic bar alone: the other looks the original's repository carries —
/// the morphing pill, the neon glow, the bubbles, the capsule — left with
/// their picker.

/// URnetwork's palette, the tokens the ported pieces draw with.
abstract final class UrTokens {
  /// The screens' background (Black).
  static const bg = Color(0xFF101010);

  /// Tinted containers and cards (OffBlack).
  static const bgTinted = Color(0xFF1C1C1C);

  /// Primary text (OffWhite) and the secondary and tertiary inks.
  static const ink = Color(0xFFF8F8F8);
  static const muted = Color(0xFF989898);
  static const faint = Color(0xFF5A5A5A);

  /// Hairlines and card outlines (white at twelve percent).
  static const border = Color(0x1FFFFFFF);

  /// The selected tab's pink (Pink300) and the button's blue (Blue400).
  static const pink = Color(0xFFED8FFF);
  static const blue = Color(0xFF638BFC);

  /// The bottom bar's surface: the elevated black.
  static const surface = Color(0xFF1C1C1C);
}

/// The headline the ported screens carry, the original's top bar title:
/// twenty-four, bold, centered. Latin reads in Space Grotesk, Persian and
/// Arabic fall through to Vazirmatn.
TextStyle urTitleStyle(BuildContext context) {
  final code = Localizations.localeOf(context).languageCode;
  final latin = code != 'fa' && code != 'ar';
  return TextStyle(
    fontSize: 24,
    height: 1.0,
    fontWeight: FontWeight.w700,
    fontFamily: latin ? 'SpaceGrotesk' : 'Vazirmatn',
    color: UrTokens.ink,
  );
}

/// The press feedback: while the pointer is down the child eases to a
/// touch of its size and springs back on release, the app-wide soft bounce.
class UrPressable extends StatefulWidget {
  const UrPressable({
    super.key,
    required this.child,
    this.onTap,
    this.scaleDown = 0.96,
    this.haptic = false,
  });

  final Widget child;
  final VoidCallback? onTap;
  final double scaleDown;
  final bool haptic;

  @override
  State<UrPressable> createState() => _UrPressableState();
}

class _UrPressableState extends State<UrPressable>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 220),
    value: 1,
  );

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  void _set(bool down) {
    if (!mounted) return;
    _c.animateTo(down ? widget.scaleDown : 1,
        curve: down ? Curves.easeOutCubic : Curves.easeOutBack);
  }

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      behavior: HitTestBehavior.opaque,
      onTapDown: (_) => _set(true),
      onTapCancel: () => _set(false),
      onTapUp: (_) => _set(false),
      onTap: widget.onTap == null
          ? null
          : () {
              if (widget.haptic) HapticFeedback.selectionClick();
              widget.onTap!();
            },
      child: AnimatedBuilder(
        animation: _c,
        builder: (context, child) =>
            Transform.scale(scale: _c.value, child: child),
        child: widget.child,
      ),
    );
  }
}

/// The entrance every section and card walks in with: it starts a touch
/// below its place and a touch small, settles up into its seat while it
/// fills in, later siblings a beat later, the stagger capped so long
/// lists never queue behind their delays. The system's reduce-motion
/// asks for quiet: the entrance lands without its walk.
class UrEntrance extends StatefulWidget {
  const UrEntrance({super.key, required this.index, required this.child});

  final int index;
  final Widget child;

  @override
  State<UrEntrance> createState() => _UrEntranceState();
}

class _UrEntranceState extends State<UrEntrance>
    with SingleTickerProviderStateMixin {
  late final AnimationController _c = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 380),
  );
  late final Animation<double> _a = CurvedAnimation(
    parent: _c,
    curve: Curves.easeOutCubic,
  );

  @override
  void initState() {
    super.initState();
    // The system's reduce-motion: the section lands whole, no walk.
    if (WidgetsBinding
        .instance
        .platformDispatcher
        .accessibilityFeatures
        .disableAnimations) {
      _c.value = 1;
      return;
    }
    Future.delayed(
      Duration(milliseconds: (widget.index * 45).clamp(0, 360).toInt()),
      () {
        if (mounted) _c.forward();
      },
    );
  }

  @override
  void dispose() {
    _c.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _a,
      builder: (context, child) => Opacity(
        opacity: _a.value.clamp(0.0, 1.0).toDouble(),
        child: Transform.translate(
          offset: Offset(0, 16 * (1 - _a.value)),
          child: Transform.scale(
            scale: 0.985 + 0.015 * _a.value,
            child: child,
          ),
        ),
      ),
      child: widget.child,
    );
  }
}

/// The app's switch, the original's own: a 36×20 track drawn with a 2 dp
/// stroke, the thumb a 6 dp circle that rides the track's width, the
/// checked state a filled Blue400 track with a background-colored thumb.
class UrSwitch extends StatelessWidget {
  const UrSwitch({super.key, required this.checked, required this.onToggle});

  final bool checked;
  final VoidCallback onToggle;

  @override
  Widget build(BuildContext context) {
    const width = 36.0;
    const height = 20.0;
    const gap = 4.0;
    const stroke = 2.0;
    final thumbRadius = height / 2 - gap;
    final track = UrTokens.blue;
    final thumb = checked ? UrTokens.bg : UrTokens.blue;
    final target = checked
        ? width - thumbRadius - gap
        : thumbRadius + gap;

    return Semantics(
      toggled: checked,
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: onToggle,
        child: Container(
          // the 48 dp square the original reserves for the touch target
          width: 48,
          height: 48,
          alignment: Alignment.center,
          child: TweenAnimationBuilder<double>(
            tween: Tween(end: target),
            duration: const Duration(milliseconds: 250),
            curve: Curves.easeOutCubic,
            builder: (context, x, _) => CustomPaint(
              size: const Size(width, height),
              painter: _UrSwitchPainter(
                x: x,
                thumbRadius: thumbRadius,
                stroke: stroke,
                track: track,
                fill: checked ? track : Colors.transparent,
                thumb: thumb,
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _UrSwitchPainter extends CustomPainter {
  const _UrSwitchPainter({
    required this.x,
    required this.thumbRadius,
    required this.stroke,
    required this.track,
    required this.fill,
    required this.thumb,
  });

  final double x;
  final double thumbRadius;
  final double stroke;
  final Color track;
  final Color fill;
  final Color thumb;

  @override
  void paint(Canvas canvas, Size size) {
    final r = RRect.fromRectAndRadius(
      Offset.zero & size,
      const Radius.circular(10),
    );
    if (fill.a > 0) canvas.drawRRect(r, Paint()..color = fill);
    canvas.drawRRect(
      r,
      Paint()
        ..color = track
        ..style = PaintingStyle.stroke
        ..strokeWidth = stroke,
    );
    canvas.drawCircle(Offset(x, size.height / 2), thumbRadius,
        Paint()..color = thumb);
  }

  @override
  bool shouldRepaint(_UrSwitchPainter old) =>
      old.x != x || old.fill != fill || old.thumb != thumb;
}

// ---------------------------------------------------------------------------
// The automatic choices' own marks (the servers strip).
// ---------------------------------------------------------------------------

/// The two automatic choices' marks, drawn as clean vectors in the flag's
/// own seat: the recommended seat's sparkle and the fastest seat's bolt —
/// the same standard shapes at any size, centered in their plate, nothing
/// borrowed and nothing cramped. [selected] turns the mark the chosen
/// seat's pink, the way the tile's ring does.
class UrAutoMark extends StatelessWidget {
  const UrAutoMark({super.key, required this.fastest, this.selected = false});

  /// True for the fastest seat's bolt, false for the recommended seat's
  /// sparkle.
  final bool fastest;
  final bool selected;

  @override
  Widget build(BuildContext context) {
    final ink = selected ? UrTokens.pink : UrTokens.ink;
    return Container(
      width: 34,
      height: 26,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: (selected ? UrTokens.pink : Colors.white)
            .withValues(alpha: selected ? 0.16 : 0.08),
        borderRadius: BorderRadius.circular(6),
        border: Border.all(
          color: (selected ? UrTokens.pink : Colors.white)
              .withValues(alpha: selected ? 0.30 : 0.10),
        ),
      ),
      child: CustomPaint(
        size: const Size(16, 16),
        painter: _UrAutoMarkPainter(fastest: fastest, color: ink),
      ),
    );
  }
}

class _UrAutoMarkPainter extends CustomPainter {
  const _UrAutoMarkPainter({required this.fastest, required this.color});

  final bool fastest;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final w = size.width;
    final h = size.height;
    if (fastest) {
      // The bolt: one filled shape, round joins, the classic read.
      final paint = Paint()
        ..color = color
        ..style = PaintingStyle.fill
        ..strokeJoin = StrokeJoin.round
        ..isAntiAlias = true;
      canvas.drawPath(
        Path()
          ..moveTo(w * 0.62, h * 0.06)
          ..lineTo(w * 0.28, h * 0.56)
          ..lineTo(w * 0.47, h * 0.56)
          ..lineTo(w * 0.38, h * 0.94)
          ..lineTo(w * 0.72, h * 0.44)
          ..lineTo(w * 0.53, h * 0.44)
          ..close(),
        paint,
      );
      return;
    }
    // The sparkle: four points drawn with quadratic curves, so the
    // sides bow in the way a star's do — the recommendation's own read.
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill
      ..isAntiAlias = true;
    final cx = w / 2;
    final cy = h / 2;
    final r = w * 0.46;
    final waist = w * 0.10;
    canvas.drawPath(
      Path()
        ..moveTo(cx, cy - r)
        ..quadraticBezierTo(cx + waist * 0.6, cy - waist * 0.6, cx + r, cy)
        ..quadraticBezierTo(cx + waist * 0.6, cy + waist * 0.6, cx, cy + r)
        ..quadraticBezierTo(cx - waist * 0.6, cy + waist * 0.6, cx - r, cy)
        ..quadraticBezierTo(cx - waist * 0.6, cy - waist * 0.6, cx, cy - r)
        ..close(),
      paint,
    );
  }

  @override
  bool shouldRepaint(_UrAutoMarkPainter old) =>
      old.fastest != fastest || old.color != color;
}

// ---------------------------------------------------------------------------
// The navigation.
// ---------------------------------------------------------------------------

/// One bar tab: the icon and its label. The icon can carry its outline
/// twin, which the idle seat wears while the chosen one fills in.
class UrNavItem {
  const UrNavItem(this.icon, this.label, {this.outlineIcon});
  final IconData icon;
  final String label;

  /// The idle seat's own outline cut of the same glyph; null keeps the
  /// one icon at both states.
  final IconData? outlineIcon;
}

/// The tunnel's own signal the bar carries on the home seat: a small
/// dot beside the icon — green while the tunnel runs, amber while it
/// works to stand, and nothing while it rests.
enum UrNavSignal { off, connecting, on }

/// The classic bottom bar: a full-width bar at the screen's foot, each tab
/// an icon over its name. The bar never floats, never morphs; the page's
/// content reads over it nowhere. Its ideas, all of them about the light
/// and the ride:
///
/// - the chosen seat's stage light behind the icon breathes, slow and
///   quiet;
/// - the selection hair is a comet: it leaves the seat it stood on and
///   rides to the one the finger chose, a ribbon of pink that stretches
///   behind the head with the travel and gathers itself back into the
///   neat dash as it lands — mirroring itself in the right-to-left
///   languages, because the seats are geometry, not direction;
/// - the icon swaps its outline for its fill and lifts into its own glow
///   with a small pop;
/// - the home seat carries the tunnel's dot: green breathing while the
///   session stands, amber while the walk is under way.
class UrNavBar extends StatefulWidget {
  const UrNavBar({
    super.key,
    required this.items,
    required this.index,
    required this.onSelect,
    this.signal = UrNavSignal.off,
  });

  final List<UrNavItem> items;
  final int index;
  final ValueChanged<int> onSelect;

  /// The tunnel's state on the home seat's dot.
  final UrNavSignal signal;

  @override
  State<UrNavBar> createState() => _UrNavBarState();
}

class _UrNavBarState extends State<UrNavBar> with TickerProviderStateMixin {
  /// The chosen seat's slow breath: the stage light swells and settles,
  /// the bar alive without ever asking for attention. The system's
  /// reduce-motion (and every test's still world) holds the breath: the
  /// light stands at its mid strength and no frame is scheduled.
  late final AnimationController _breath = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 1600),
    value: 0.5,
  );

  /// The comet's ride: from the seat it stood on to the seat the finger
  /// chose. The value stands at 1 (arrived) until a tab changes sends it
  /// riding again. When the head lands, the landing spark fires once.
  late final AnimationController _travel = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 520),
    value: 1,
  )
    ..addListener(() => setState(() {}))
    ..addStatusListener((status) {
      if (status == AnimationStatus.completed) _landSpark();
    });

  /// The landing spark: a small ring and three rays where the comet's
  /// head touches down, gone in a blink — the arrival felt, not announced.
  /// The reduce-motion world and every test's still world never fire it.
  late final AnimationController _spark = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 460),
  )..addListener(() => setState(() {}));

  /// The spark's one life: fired when the ride completes, unless the
  /// system holds the animation still.
  void _landSpark() {
    if (!mounted) return;
    if (MediaQuery.maybeOf(context)?.disableAnimations ?? false) return;
    _spark.forward(from: 0);
  }

  /// The alignment the comet leaves behind, in visual seat centers —
  /// mirrored where the seats mirror. Its first value never shows: the
  /// ride starts arrived, at the seat the bar opens on.
  late double _from = _seatCenter(widget.index);

  @override
  void initState() {
    super.initState();
    if (!WidgetsBinding
        .instance
        .platformDispatcher
        .accessibilityFeatures
        .disableAnimations) {
      _breath.repeat(reverse: true);
    }
  }

  @override
  void didUpdateWidget(UrNavBar old) {
    super.didUpdateWidget(old);
    if (old.index == widget.index) return;
    final still = MediaQuery.maybeOf(context)?.disableAnimations ?? false;
    _from = _seatX(old.index);
    if (still) {
      _travel.value = 1;
    } else {
      _travel.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _breath.dispose();
    _travel.dispose();
    super.dispose();
  }

  /// The seat's own center across the bar: geometry, not direction — the
  /// row of expanded seats puts every seat where it stands, so the comet
  /// mirrors by itself in the right-to-left languages.
  double _seatCenter(int seat) {
    final n = widget.items.length;
    return n <= 1 ? 0.5 : (seat + 0.5) / n;
  }

  /// The seat's VISUAL center: the row of seats lays its first child at
  /// the leading edge — the right side in the right-to-left languages —
  /// so the comet's fractions mirror there too, and the hair lands under
  /// the seat the finger chose in every direction. (The light below
  /// mirrors by its own alignment; the hair mirrors here, in the same
  /// geometry, so the two never disagree about where the seat is.)
  double _seatX(int seat) =>
      Directionality.of(context) == TextDirection.rtl
      ? 1.0 - _seatCenter(seat)
      : _seatCenter(seat);

  @override
  Widget build(BuildContext context) {
    final items = widget.items;
    final index = widget.index;
    return Container(
      decoration: const BoxDecoration(
        color: UrTokens.surface,
        border: Border(top: BorderSide(color: UrTokens.border)),
      ),
      child: SafeArea(
        top: false,
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // The chosen tab's comet: three pixels of pink under the top
            // edge, riding seat to seat, stretching with the travel and
            // landing as the neat dash it rests as.
            SizedBox(
              height: 3,
              width: double.infinity,
              child: CustomPaint(
                painter: _CometPainter(
                  from: _from,
                  to: _seatX(index),
                  t: _travel.value,
                  color: UrTokens.pink,
                ),
              ),
            ),
            Stack(
              children: [
                // The landing spark: behind the light and the seats, a
                // small arrival where the comet's head touches down. It
                // paints nothing while it rests (its life is 0), so the
                // resting bar draws exactly what it always drew.
                Positioned.fill(
                  child: CustomPaint(
                    painter: _SparkPainter(
                      x: _seatX(index),
                      t: _spark.value,
                      color: UrTokens.pink,
                    ),
                  ),
                ),
                // The stage light: the chosen seat's own soft glow,
                // breathing while it stands — the eye lands where the
                // tunnel's doors live. The system's reduce-motion holds
                // the breath and keeps the light.
                Positioned.fill(
                  child: AnimatedBuilder(
                    animation: _breath,
                    builder: (context, _) {
                      final t = MediaQuery.of(context).disableAnimations
                          ? 0.5
                          : Curves.easeInOut.transform(_breath.value);
                      return AnimatedAlign(
                        duration: const Duration(milliseconds: 340),
                        curve: Curves.easeOutBack,
                        // Alignment is not direction-aware: in the
                        // right-to-left languages the first tab stands at
                        // the right, so the gliding light mirrors too.
                        alignment: Alignment(
                          (items.length <= 1
                                  ? 0.0
                                  : (index / (items.length - 1)) * 2 - 1) *
                              (Directionality.of(context) ==
                                      TextDirection.rtl
                                  ? -1
                                  : 1),
                          0,
                        ),
                        child: FractionallySizedBox(
                          widthFactor: 1 / items.length,
                          heightFactor: 1,
                          child: Center(
                            child: Container(
                              width: 64,
                              height: 40,
                              decoration: BoxDecoration(
                                borderRadius: BorderRadius.circular(20),
                                gradient: RadialGradient(
                                  colors: [
                                    UrTokens.pink
                                        .withValues(alpha: 0.10 + 0.08 * t),
                                    UrTokens.pink.withValues(alpha: 0.0),
                                  ],
                                ),
                              ),
                            ),
                          ),
                        ),
                      );
                    },
                  ),
                ),
                Row(
                  children: [
                    for (var i = 0; i < items.length; i++)
                      Expanded(child: _tab(context, i)),
                  ],
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }

  Widget _tab(BuildContext context, int i) {
    final selected = i == widget.index;
    final item = widget.items[i];
    final dot = i == 0 && widget.signal != UrNavSignal.off;
    final dotColor = widget.signal == UrNavSignal.on
        ? const Color(0xFF3ECF6F)
        : const Color(0xFFF5C242);
    return UrPressable(
      scaleDown: 0.94,
      haptic: true,
      onTap: () => widget.onSelect(i),
      child: Semantics(
        selected: selected,
        button: true,
        child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // The chosen icon lifts into its own glow and eases back to
            // its seat when another tab takes the light — with a small
            // pop on the way, the overshoot's own breath of size. The
            // outline twin hands the seat to its fill as the light
            // arrives; the home seat wears the tunnel's dot, breathing
            // with the bar's own light.
            TweenAnimationBuilder<double>(
              tween: Tween(end: selected ? 1.0 : 0.0),
              duration: const Duration(milliseconds: 280),
              curve: Curves.easeOutBack,
              builder: (context, raw, _) {
                final t = raw.clamp(0.0, 1.0).toDouble();
                // The pop: only the curve's own overshoot raises the size
                // — the seats at rest (raw 0 and raw 1) stand at their
                // true size, the mid-ride breathes a touch larger.
                final pop = (1.0 + (raw.abs() - 1.0).clamp(0.0, 0.12) * 1.5)
                    .clamp(1.0, 1.18)
                    .toDouble();
                final outline = item.outlineIcon;
                Widget glyph(IconData g) => Icon(
                  g,
                  size: 24,
                  color: Color.lerp(UrTokens.muted, UrTokens.pink, t),
                  shadows: [
                    Shadow(
                      color: UrTokens.pink.withValues(alpha: 0.40 * t),
                      blurRadius: 10 * t,
                    ),
                  ],
                );
                final inner = outline == null
                    ? glyph(item.icon)
                    : SizedBox(
                        width: 24,
                        height: 24,
                        child: Stack(
                          alignment: Alignment.center,
                          children: [
                            Opacity(opacity: t, child: glyph(item.icon)),
                            Opacity(
                              opacity: (1 - t).clamp(0.0, 1.0).toDouble(),
                              child: glyph(outline),
                            ),
                          ],
                        ),
                      );
                return Transform.translate(
                  offset: Offset(0, -2 * raw.clamp(0.0, 1.2).toDouble()),
                  child: Transform.scale(
                    scale: pop,
                    child: dot
                        ? SizedBox(
                            width: 24,
                            height: 24,
                            child: Stack(
                              clipBehavior: Clip.none,
                              alignment: Alignment.center,
                              children: [
                                inner,
                                Positioned(
                                  top: -3,
                                  right: -6,
                                  child: AnimatedBuilder(
                                    animation: _breath,
                                    builder: (context, _) {
                                      final quiet = MediaQuery.of(context)
                                          .disableAnimations;
                                      final t = quiet
                                          ? 0.5
                                          : Curves.easeInOut
                                              .transform(_breath.value);
                                      return Container(
                                        width: 6,
                                        height: 6,
                                        decoration: BoxDecoration(
                                          shape: BoxShape.circle,
                                          color: dotColor,
                                          boxShadow: [
                                            BoxShadow(
                                              color: dotColor.withValues(
                                                  alpha: 0.20 + 0.45 * t),
                                              blurRadius: 5,
                                              spreadRadius: 0.5,
                                            ),
                                          ],
                                        ),
                                      );
                                    },
                                  ),
                                ),
                              ],
                            ),
                          )
                        : inner,
                  ),
                );
              },
            ),
            const SizedBox(height: 4),
            // The name rides with its icon: a hair up while the seat takes
            // the light, its tracking and its weight easing in with the
            // same curve — the label joins the pop instead of standing
            // while the icon moves.
            TweenAnimationBuilder<double>(
              tween: Tween(end: selected ? 1.0 : 0.0),
              duration: const Duration(milliseconds: 280),
              curve: Curves.easeOutCubic,
              builder: (context, t, _) => Transform.translate(
                offset: Offset(0, -1.5 * t),
                child: Text(
                  item.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: TextStyle(
                    fontSize: 11.5,
                    height: 1.0,
                    letterSpacing: 0.2 + 0.3 * t,
                    fontWeight: FontWeight.lerp(
                      FontWeight.w400,
                      FontWeight.w700,
                      t,
                    ),
                    color: Color.lerp(UrTokens.muted, UrTokens.pink, t),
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
}

/// The selection hair as a comet. The head rides from the seat it stood
/// on to the seat the finger chose on the eased curve; the ribbon behind
/// it stretches with the ride and gathers back into the neat 22 dp dash
/// as the head lands. At rest — and in every still world the tests and
/// the reduce-motion hold — it is the dash it always was, in the same
/// place and the same glow, so nothing else on the page moves.
class _CometPainter extends CustomPainter {
  const _CometPainter({
    required this.from,
    required this.to,
    required this.t,
    required this.color,
  });

  final double from;
  final double to;
  final double t;
  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    final span = size.width;
    final x0 = from * span;
    final x1 = to * span;
    final eased = Curves.easeOutCubic.transform(t.clamp(0.0, 1.0));
    final head = x0 + (x1 - x0) * eased;
    // The ribbon: the ride's own stretch — it grows with the movement
    // and gathers back as the head arrives, never shorter than the dash
    // it rests as.
    final ride = (t.clamp(0.0, 1.0) * (1 - eased)).clamp(0.0, 1.0);
    final stretch = (x1 - x0).abs() * ride;
    final width = (22.0 + stretch).clamp(22.0, span);
    final left = (head - width / 2).clamp(0.0, span - width);
    final rrect = RRect.fromRectAndCorners(
      Rect.fromLTWH(left, 0, width, size.height),
      topLeft: const Radius.circular(2),
      topRight: const Radius.circular(2),
      bottomLeft: const Radius.circular(2),
      bottomRight: const Radius.circular(2),
    );
    // The glow first, the dash over it: the blurred pass spreads a soft
    // halo around the hair, the sharp pass keeps its own clean read.
    canvas.drawRRect(
      rrect,
      Paint()
        ..color = color.withValues(alpha: 0.45)
        ..maskFilter = const MaskFilter.blur(BlurStyle.normal, 3)
        ..isAntiAlias = true,
    );
    canvas.drawRRect(
      rrect,
      Paint()
        ..color = color
        ..style = PaintingStyle.fill
        ..isAntiAlias = true,
    );
  }

  @override
  bool shouldRepaint(_CometPainter old) =>
      old.from != from || old.to != to || old.t != t || old.color != color;
}

/// The landing spark: where the comet's head touches down, a small ring
/// opens and three rays ride a little way out, all fading as they go —
/// the arrival felt, then gone in under half a second. Painted behind
/// the seats, at the hair's own height, on the same mirrored geometry
/// the comet rides. While it rests (its life at 0, and again at 1) it
/// paints nothing at all, so the still worlds and the resting bar draw
/// exactly what they always drew.
class _SparkPainter extends CustomPainter {
  const _SparkPainter({
    required this.x,
    required this.t,
    required this.color,
  });

  /// The landing seat's visual center, as a fraction of the width.
  final double x;

  /// The spark's own life, 0..1.
  final double t;

  final Color color;

  @override
  void paint(Canvas canvas, Size size) {
    if (t <= 0.0 || t >= 1.0) return;
    final fade = (1.0 - t).clamp(0.0, 1.0);
    final eased = Curves.easeOutCubic.transform(t);
    final cx = x.clamp(0.0, 1.0) * size.width;
    const cy = 1.5;
    // The ring: it opens from the dash's own height outward, thinning
    // with the fade.
    canvas.drawCircle(
      Offset(cx, cy),
      2.0 + 9.0 * eased,
      Paint()
        ..style = PaintingStyle.stroke
        ..strokeWidth = 1.2
        ..color = color.withValues(alpha: 0.8 * fade)
        ..isAntiAlias = true,
    );
    // The rays: three short strokes fanning downward, riding out as the
    // ring opens — the arrival's own little crown.
    final ray = Paint()
      ..style = PaintingStyle.stroke
      ..strokeWidth = 1.4
      ..strokeCap = StrokeCap.round
      ..color = color.withValues(alpha: 0.7 * fade)
      ..isAntiAlias = true;
    const angles = [-0.5, 0.0, 0.5];
    for (final angle in angles) {
      final dir = Offset(math.sin(angle), math.cos(angle));
      final start = 3.0 + 4.0 * eased;
      canvas.drawLine(
        Offset(cx, cy) + dir * start,
        Offset(cx, cy) + dir * (start + 3.0 + 6.0 * eased),
        ray,
      );
    }
  }

  @override
  bool shouldRepaint(_SparkPainter old) =>
      old.t != t || old.x != x || old.color != color;
}
