import 'package:material_ui/material_ui.dart';
import 'package:flutter/services.dart';
import 'design_style.dart' show scriptSpacing;

/// URnetwork's own widgets, ported as they ship.
///
/// The values are the original's: the switch is a 36×20 track with a 2 dp
/// stroke and a 6 dp thumb, the labels walk in with the app-wide entrance,
/// and every press answers with the soft bounce. The navigation is the
/// classic bar alone: the other looks the original's repository carries —
/// the morphing pill, the neon glow, the bubbles, the capsule — left with
/// their picker.

/// URnetwork's palette, one full set for each mode the app wears.
///
/// The night is the original's own stock — the near-black canvases, the
/// off-white ink, the pink and the blue. The day is the same palette
/// re-read on paper: the white cards on the pale ground, the near-black
/// ink, and the pink and the blue stepped deeper so they keep their read
/// on the light. The app's theme builder points [UrTokens] at the set
/// the mode asks for; every piece that draws reads through the getters
/// and follows the mode without knowing it exists.
class UrPalette {
  const UrPalette({
    required this.bg,
    required this.bgTinted,
    required this.ink,
    required this.muted,
    required this.faint,
    required this.border,
    required this.pink,
    required this.blue,
    required this.surface,
    required this.isDay,
  });

  /// Whether this is the day's set: the state colors that carry no token
  /// of their own read the flag and step deep for the paper.
  final bool isDay;

  /// The screens' background.
  final Color bg;

  /// Tinted containers and cards.
  final Color bgTinted;

  /// Primary text and the secondary and tertiary inks.
  final Color ink;
  final Color muted;
  final Color faint;

  /// Hairlines and card outlines.
  final Color border;

  /// The selected tab's pink and the button's blue.
  final Color pink;
  final Color blue;

  /// The dock's surface: the elevated layer.
  final Color surface;

  /// The night: the original's own colors.
  static const night = UrPalette(
    isDay: false,
    bg: Color(0xFF101010),
    bgTinted: Color(0xFF1C1C1C),
    ink: Color(0xFFF8F8F8),
    muted: Color(0xFF989898),
    faint: Color(0xFF5A5A5A),
    border: Color(0x1FFFFFFF),
    pink: Color(0xFFED8FFF),
    blue: Color(0xFF638BFC),
    surface: Color(0xFF1C1C1C),
  );

  /// The day: the same design on paper. The card reads a shade apart
  /// from the ground, the border is the black's own hair, and the two
  /// hues step deep enough to carry their weight on white.
  static const day = UrPalette(
    isDay: true,
    bg: Color(0xFFF4F4F6),
    bgTinted: Color(0xFFFFFFFF),
    ink: Color(0xFF161616),
    muted: Color(0xFF6C6C70),
    faint: Color(0xFFA6A6AC),
    border: Color(0x1F000000),
    pink: Color(0xFFB15CDB),
    blue: Color(0xFF3D63E8),
    surface: Color(0xFFFFFFFF),
  );
}

/// URnetwork's palette, the tokens the ported pieces draw with. The
/// getters read the palette the app's theme builder pointed here — the
/// whole design follows the mode the app wears.
abstract final class UrTokens {
  /// The palette this build of the tree draws with. The app's theme
  /// builder is the one hand that sets it; the tests may set it too.
  static UrPalette palette = UrPalette.night;

  /// The screens' background.
  static Color get bg => palette.bg;

  /// Tinted containers and cards.
  static Color get bgTinted => palette.bgTinted;

  /// Primary text and the secondary and tertiary inks.
  static Color get ink => palette.ink;
  static Color get muted => palette.muted;
  static Color get faint => palette.faint;

  /// Hairlines and card outlines.
  static Color get border => palette.border;

  /// The selected tab's pink and the button's blue.
  static Color get pink => palette.pink;
  static Color get blue => palette.blue;

  /// The dock's surface: the elevated layer.
  static Color get surface => palette.surface;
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
/// The floating dock: the bar left the screen's foot and stands on its
/// own island a breath above it — the seats ride inside one rounded
/// plate, and the chosen seat wears a ring of the app's own gradient
/// (the blue it connects with, into the pink it marks with) around its
/// icon and its name. The ideas, all of them about the ring and the
/// ride:
///
/// - the dock hugs the page's width, floats over the content, and casts
///   the soft shadow an island casts; nothing else of the page stands
///   behind it — the shell keeps the drawer and the lists above the
///   dock's own line;
/// - the ring is one piece that travels: the chosen seat's ring slides
///   between the seats with the eased ease, the glow arriving with it,
///   and it lands on the seat the finger chose — one motion from seat to
///   seat, not a disappearance and a birth;
/// - the icon swaps its outline for its fill while the ring lands and
///   the name's weight rides the same curve — one motion, not many;
/// - the home seat carries the tunnel's dot: green breathing while the
///   session stands, amber while the walk is under way;
/// - the seats are geometry, not direction: the row mirrors itself in
///   the right-to-left languages, and the traveling ring rides
///   AlignmentDirectional, so it follows the finger on both sides;
/// - the reduce-motion world (and every test's still world) gets the
///   same bar with the 1 ms ride the durations already ask for.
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

/// The dock's own footprint above the screen's foot: the plate's
/// padding, the seat's padding, and the tallest content the seat can
/// carry, with the float (the margin under the plate) and the system's
/// own inset under both. A page that draws under the dock reads the
/// whole slot from its own MediaQuery — the scaffold's `extendBody`
/// puts the bar's measured height in the body's bottom padding.
const double kUrDockFloat = 12.0;

class _UrNavBarState extends State<UrNavBar>
    with SingleTickerProviderStateMixin {
  /// The tunnel dot's slow breath: green standing bright and settling,
  /// the bar alive without ever asking for attention. The system's
  /// reduce-motion (and every test's still world) holds the breath: the
  /// dot stands at its mid strength and no frame is scheduled.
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
    final dark = Theme.of(context).brightness == Brightness.dark;
    final still = MediaQuery.of(context).disableAnimations;
    final count = widget.items.length;
    // The traveling ring's seat in the row's own fractions: the first
    // seat's start, the last's end, the middle seats between — the row's
    // direction is the alignment's, so the ring rides the mirrored side
    // in the right-to-left languages too.
    final x = count <= 1 ? 0.0 : 2 * widget.index / (count - 1) - 1;
    return Container(
      margin: const EdgeInsets.symmetric(horizontal: 16),
      child: SafeArea(
        top: false,
        child: Container(
          margin: const EdgeInsets.only(bottom: kUrDockFloat),
          padding: const EdgeInsets.all(8),
          decoration: BoxDecoration(
            color: UrTokens.surface,
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: UrTokens.border),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withValues(alpha: dark ? 0.45 : 0.10),
                blurRadius: 24,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Stack(
            children: [
              // The ring: one piece that travels from seat to seat. It
              // fills a seat's exact fraction of the row, the gradient's
              // own hair drawn around it, its glow arriving with the
              // ride, and the surface inside keeps the seat's own ground
              // under the icon and the name.
              Positioned.fill(
                child: AnimatedAlign(
                  alignment: AlignmentDirectional(x, 0),
                  duration: Duration(milliseconds: still ? 1 : 380),
                  curve: Curves.easeOutCubic,
                  child: FractionallySizedBox(
                    widthFactor: 1 / count,
                    heightFactor: 1,
                    child: Container(
                      decoration: BoxDecoration(
                        borderRadius: BorderRadius.circular(22),
                        gradient: LinearGradient(colors: [
                          UrTokens.blue,
                          UrTokens.pink,
                        ]),
                        boxShadow: [
                          BoxShadow(
                            color: UrTokens.pink.withValues(alpha: 0.32),
                            blurRadius: 16,
                          ),
                        ],
                      ),
                      padding: const EdgeInsets.all(1.5),
                      child: Container(
                        decoration: BoxDecoration(
                          borderRadius: BorderRadius.circular(20.5),
                          color: UrTokens.surface,
                        ),
                      ),
                    ),
                  ),
                ),
              ),
              Row(
                children: [
                  for (var i = 0; i < count; i++)
                    Expanded(child: _seat(context, i)),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  /// One seat: the icon that swaps its cut while the ring lands, the
  /// name that rides the same curve, and the home seat's own dot
  /// breathing over the icon. The ring itself is the dock's — the seat
  /// carries only its content.
  Widget _seat(BuildContext context, int i) {
    final selected = i == widget.index;
    final item = widget.items[i];
    final still = MediaQuery.of(context).disableAnimations;
    final dot = i == 0 && widget.signal != UrNavSignal.off;
    final dotColor = widget.signal == UrNavSignal.on
        ? const Color(0xFF3ECF6F)
        : const Color(0xFFF5C242);
    return UrPressable(
      scaleDown: 0.96,
      haptic: true,
      onTap: () => widget.onSelect(i),
      child: Semantics(
        selected: selected,
        button: true,
        child: TweenAnimationBuilder<double>(
          tween: Tween(end: selected ? 1.0 : 0.0),
          duration: Duration(milliseconds: still ? 1 : 340),
          curve: Curves.easeOutCubic,
          builder: (context, t, _) {
            final ring = t.clamp(0.0, 1.0).toDouble();
            // The icon: the outline twin hands the seat to its fill as
            // the ring arrives, the color leaving the gray for the ink.
            Widget glyph(IconData g, double toward) => Icon(
              g,
              size: 22,
              color: Color.lerp(UrTokens.muted, UrTokens.ink, toward),
            );
            final outline = item.outlineIcon;
            final icon = outline == null
                ? glyph(item.icon, ring)
                : SizedBox(
                    width: 24,
                    height: 24,
                    child: Stack(
                      alignment: Alignment.center,
                      children: [
                        Opacity(opacity: ring, child: glyph(item.icon, 1.0)),
                        Opacity(
                          opacity: (1 - ring).clamp(0.0, 1.0).toDouble(),
                          child: glyph(outline, 0.0),
                        ),
                      ],
                    ),
                  );
            // The home seat's dot: the tunnel's own light, breathing
            // with the bar — the seat answers "is it on" at a glance.
            final iconWithDot = dot
                ? Stack(
                    clipBehavior: Clip.none,
                    alignment: Alignment.center,
                    children: [
                      icon,
                      PositionedDirectional(
                        top: -4,
                        end: -7,
                        child: AnimatedBuilder(
                          animation: _breath,
                          builder: (context, _) {
                            final quiet =
                                MediaQuery.of(context).disableAnimations;
                            final b = quiet
                                ? 0.5
                                : Curves.easeInOut.transform(_breath.value);
                            return Container(
                              width: 6,
                              height: 6,
                              decoration: BoxDecoration(
                                shape: BoxShape.circle,
                                color: dotColor,
                                boxShadow: [
                                  BoxShadow(
                                    color: dotColor.withValues(
                                      alpha: 0.20 + 0.45 * b,
                                    ),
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
                  )
                : icon;
            return Padding(
              padding:
                  const EdgeInsets.symmetric(horizontal: 16, vertical: 11),
              child: Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  iconWithDot,
                  const SizedBox(width: 9),
                  Flexible(
                    child: Text(
                      item.label,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: TextStyle(
                        fontSize: 13.5,
                        height: 1.0,
                        letterSpacing: scriptSpacing(
                          item.label,
                          0.2 + 0.2 * ring,
                        ),
                        fontWeight: FontWeight.lerp(
                          FontWeight.w500,
                          FontWeight.w700,
                          ring,
                        ),
                        color: Color.lerp(UrTokens.muted, UrTokens.ink, ring),
                      ),
                    ),
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}
