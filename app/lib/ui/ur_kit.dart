import 'dart:ui' show ImageFilter;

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
/// below its place and settles up into it, later siblings a beat later,
/// the stagger capped so long lists never queue behind their delays.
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
    duration: const Duration(milliseconds: 340),
  );
  late final Animation<double> _a = CurvedAnimation(
    parent: _c,
    curve: Curves.fastOutSlowIn,
  );

  @override
  void initState() {
    super.initState();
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
          offset: Offset(0, 14 * (1 - _a.value)),
          child: child,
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
// The navigation.
// ---------------------------------------------------------------------------

/// One bar tab: the icon and its label.
class UrNavItem {
  const UrNavItem(this.icon, this.label);
  final IconData icon;
  final String label;
}

/// The bar's own tokens, the screenshot's measures: the pill floats 20
/// from the page's sides and 14 from the foot, 380 wide at most and 64
/// tall, its corners a full round, the seats inset 6.
abstract final class UrNavMetrics {
  static const margin = EdgeInsets.fromLTRB(20, 0, 20, 14);
  static const maxWidth = 380.0;
  static const height = 64.0;
  static const seatInset = 6.0;
}

/// The floating glass capsule, the UR design's own navigation: a dark
/// frosted pill over the page, each tab its own seat, the chosen one a
/// lighter glass capsule — the icon and its name inside, a hair of light
/// around them — the others their icon alone in the muted ink.
class UrGlassNav extends StatelessWidget {
  const UrGlassNav({
    super.key,
    required this.items,
    required this.index,
    required this.onSelect,
  });

  final List<UrNavItem> items;
  final int index;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      top: false,
      child: Padding(
        padding: UrNavMetrics.margin,
        child: Align(
          heightFactor: 1,
          alignment: Alignment.bottomCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: UrNavMetrics.maxWidth),
            child: ClipRRect(
              borderRadius: BorderRadius.circular(
                UrNavMetrics.height / 2,
              ),
              child: BackdropFilter(
                // the frosted glass: the page scrolls on behind
                filter: ImageFilter.blur(sigmaX: 18, sigmaY: 18),
                child: Container(
                  height: UrNavMetrics.height,
                  decoration: BoxDecoration(
                    color: UrTokens.bgTinted.withValues(alpha: 0.88),
                    borderRadius: BorderRadius.circular(
                      UrNavMetrics.height / 2,
                    ),
                    border: Border.all(color: UrTokens.border),
                    boxShadow: const [
                      BoxShadow(
                        color: Color(0x66000000),
                        blurRadius: 28,
                        offset: Offset(0, 10),
                      ),
                    ],
                  ),
                  child: Row(
                    children: [
                      for (var i = 0; i < items.length; i++)
                        Expanded(child: _seat(context, i)),
                    ],
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _seat(BuildContext context, int i) {
    final selected = i == index;
    final item = items[i];
    final child = selected
        ? Container(
            margin: const EdgeInsets.all(UrNavMetrics.seatInset),
            padding: const EdgeInsets.symmetric(horizontal: 14),
            decoration: BoxDecoration(
              // the glass capsule: a touch of the page's own light over
              // the pill, a hair of white around it, the soft glow under
              color: Colors.white.withValues(alpha: 0.10),
              borderRadius: BorderRadius.circular(
                (UrNavMetrics.height - UrNavMetrics.seatInset * 2) / 2,
              ),
              border: Border.all(color: Colors.white.withValues(alpha: 0.14)),
              boxShadow: [
                BoxShadow(
                  color: Colors.white.withValues(alpha: 0.06),
                  blurRadius: 12,
                  offset: const Offset(0, 2),
                ),
              ],
            ),
            child: Row(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Icon(item.icon, size: 20, color: UrTokens.ink),
                const SizedBox(width: 7),
                Flexible(
                  child: Text(
                    item.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      fontSize: 13.5,
                      fontWeight: FontWeight.w700,
                      color: UrTokens.ink,
                    ),
                  ),
                ),
              ],
            ),
          )
        : Icon(item.icon, size: 22, color: UrTokens.muted);
    return UrPressable(
      scaleDown: 0.94,
      haptic: true,
      onTap: () => onSelect(i),
      child: Center(child: child),
    );
  }
}

/// The sliding capsule: the same floating pill, but the chosen seat is a
/// solid blue capsule that slides to it — the icon riding inside in the
/// background's own ink, the name beside it, the other seats their icon
/// alone. The capsule glides on the soft bounce, the way a thumb expects
/// a picker to answer.
class UrSlidingCapsuleNav extends StatelessWidget {
  const UrSlidingCapsuleNav({
    super.key,
    required this.items,
    required this.index,
    required this.onSelect,
  });

  final List<UrNavItem> items;
  final int index;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final rtl = Directionality.of(context) == TextDirection.rtl;
    // Alignment is not direction-aware: in the right-to-left languages the
    // first tab stands at the right, so the capsule's x mirrors too.
    final x = (items.length <= 1
            ? 0.0
            : (index / (items.length - 1)) * 2 - 1) *
        (rtl ? -1 : 1);
    return SafeArea(
      top: false,
      child: Padding(
        padding: UrNavMetrics.margin,
        child: Align(
          heightFactor: 1,
          alignment: Alignment.bottomCenter,
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: UrNavMetrics.maxWidth),
            child: Container(
              height: UrNavMetrics.height,
              decoration: BoxDecoration(
                color: UrTokens.bgTinted.withValues(alpha: 0.88),
                borderRadius: BorderRadius.circular(UrNavMetrics.height / 2),
                border: Border.all(color: UrTokens.border),
                boxShadow: const [
                  BoxShadow(
                    color: Color(0x66000000),
                    blurRadius: 28,
                    offset: Offset(0, 10),
                  ),
                ],
              ),
              child: ClipRRect(
                borderRadius:
                    BorderRadius.circular(UrNavMetrics.height / 2),
                child: Stack(
                  children: [
                    // the capsule, sliding on the spring to the chosen seat
                    Positioned.fill(
                      child: AnimatedAlign(
                        duration: const Duration(milliseconds: 340),
                        curve: Curves.easeOutBack,
                        alignment: Alignment(x, 0),
                        child: FractionallySizedBox(
                          widthFactor: 1 / items.length,
                          heightFactor: 1,
                          child: Padding(
                            padding:
                                const EdgeInsets.all(UrNavMetrics.seatInset),
                            child: DecoratedBox(
                              decoration: BoxDecoration(
                                color: UrTokens.blue,
                                borderRadius: BorderRadius.circular(
                                  (UrNavMetrics.height -
                                          UrNavMetrics.seatInset * 2) /
                                      2,
                                ),
                                boxShadow: [
                                  BoxShadow(
                                    color: UrTokens.blue
                                        .withValues(alpha: 0.35),
                                    blurRadius: 14,
                                    offset: const Offset(0, 3),
                                  ),
                                ],
                              ),
                            ),
                          ),
                        ),
                      ),
                    ),
                    Row(
                      children: [
                        for (var i = 0; i < items.length; i++)
                          Expanded(child: _seat(context, i)),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _seat(BuildContext context, int i) {
    final selected = i == index;
    final item = items[i];
    final child = selected
        ? Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(item.icon, size: 20, color: UrTokens.bg),
              const SizedBox(width: 7),
              Flexible(
                child: Text(
                  item.label,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    fontSize: 13.5,
                    fontWeight: FontWeight.w700,
                    color: UrTokens.bg,
                  ),
                ),
              ),
            ],
          )
        : Icon(item.icon, size: 22, color: UrTokens.muted);
    return UrPressable(
      scaleDown: 0.94,
      haptic: true,
      onTap: () => onSelect(i),
      child: Center(child: child),
    );
  }
}

/// The classic bottom bar: a full-width bar at the screen's foot, each tab
/// an icon over its name, the chosen one in the pink. Plain and quiet —
/// the bar never floats, never glows, never morphs; the page's content
/// reads over it nowhere.
class UrNavBar extends StatelessWidget {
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
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: UrTokens.surface,
        border: Border(top: BorderSide(color: UrTokens.border)),
      ),
      child: SafeArea(
        top: false,
        child: Row(
          children: [
            for (var i = 0; i < items.length; i++)
              Expanded(child: _tab(context, i)),
          ],
        ),
      ),
    );
  }

  Widget _tab(BuildContext context, int i) {
    final selected = i == index;
    return UrPressable(
      scaleDown: 0.94,
      haptic: true,
      onTap: () => onSelect(i),
      child: Padding(
        padding: const EdgeInsets.symmetric(vertical: 9),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              items[i].icon,
              size: 24,
              color: selected ? UrTokens.pink : UrTokens.muted,
            ),
            const SizedBox(height: 3),
            Text(
              items[i].label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: TextStyle(
                fontSize: 11.5,
                letterSpacing: 0.2,
                fontWeight: selected ? FontWeight.w600 : FontWeight.w400,
                color: selected ? UrTokens.pink : UrTokens.muted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
