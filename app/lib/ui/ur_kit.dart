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

/// The classic bottom bar: a full-width bar at the screen's foot, each tab
/// an icon over its name. The bar never floats, never morphs; the page's
/// content reads over it nowhere. Its ideas, all of them about the light:
/// the chosen tab's stage light behind the icon breathes, slow and quiet;
/// the icon swaps its outline for its fill and lifts into its own glow;
/// the slim pink hair under the top edge glides seat to seat on the soft
/// bounce, mirroring in the right-to-left languages.
class UrNavBar extends StatefulWidget {
  const UrNavBar({
    super.key,
    required this.items,
    required this.index,
    required this.onSelect,
  });

  final List<UrNavItem> items;
  final int index;
  final ValueChanged<int> onSelect;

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
  void dispose() {
    _breath.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    final items = widget.items;
    final index = widget.index;
    // Alignment is not direction-aware: in the right-to-left languages the
    // first tab stands at the right, so the gliding lights mirror too.
    final x = (items.length <= 1
            ? 0.0
            : (index / (items.length - 1)) * 2 - 1) *
        (rtl ? -1 : 1);
    Widget seat(Widget child) => AnimatedAlign(
      duration: const Duration(milliseconds: 340),
      // The soft bounce: the light overshoots its seat by a hair and
      // settles back — a walk with a spring in it.
      curve: Curves.easeOutBack,
      alignment: Alignment(x, 0),
      child: FractionallySizedBox(
        widthFactor: 1 / items.length,
        heightFactor: 1,
        child: Center(child: child),
      ),
    );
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
            // The chosen tab's hair: three pixels of pink under the top
            // edge, gliding from seat to seat, carrying its own light.
            SizedBox(
              height: 3,
              child: seat(
                Container(
                  width: 22,
                  height: 3,
                  decoration: BoxDecoration(
                    color: UrTokens.pink,
                    borderRadius: BorderRadius.circular(2),
                    boxShadow: [
                      BoxShadow(
                        color: UrTokens.pink.withValues(alpha: 0.45),
                        blurRadius: 6,
                        spreadRadius: -1,
                      ),
                    ],
                  ),
                ),
              ),
            ),
            Stack(
              children: [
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
                      return seat(
                        Container(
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
    return UrPressable(
      scaleDown: 0.94,
      haptic: true,
      onTap: () => widget.onSelect(i),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 10),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            // The chosen icon lifts into its own glow and eases back to
            // its seat when another tab takes the light; the outline
            // twin hands the seat to its fill as the light arrives —
            // both cuts stay in the tree, one handing over by opacity.
            TweenAnimationBuilder<double>(
              tween: Tween(end: selected ? 1.0 : 0.0),
              duration: const Duration(milliseconds: 280),
              curve: Curves.easeOutBack,
              builder: (context, raw, _) {
                final t = raw.clamp(0.0, 1.0).toDouble();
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
                return Transform.translate(
                  offset: Offset(0, -2 * raw.clamp(0.0, 1.2).toDouble()),
                  child: outline == null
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
                        ),
                );
              },
            ),
            const SizedBox(height: 4),
            Text(
              item.label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11.5,
                height: 1.0,
                letterSpacing: 0.2,
                fontWeight: selected ? FontWeight.w700 : FontWeight.w400,
                color: selected ? UrTokens.pink : UrTokens.muted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
