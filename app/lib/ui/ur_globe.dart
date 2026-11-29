import 'dart:convert' show jsonDecode;
import 'dart:math' as math;

import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter/physics.dart' show SpringDescription, SpringSimulation;
import 'package:flutter/services.dart' show rootBundle;

import '../l10n/app_localizations.dart';
import 'ur_globe_data.dart';

/// The provider globe, ported as URnetwork's ships it: the dark sphere
/// with the light land, the graticule over it, and one dot per country —
/// here the dot is the country the tunnel's exit stands in, ringed the
/// way the original rings its selected provider, and the globe springs
/// onto it the same way.
///
/// Everything below is the original's own drawing, moved to Flutter:
/// the 600-unit virtual space, the d3-orthographic rotation (the same
/// three dot products, no inverse trig), the graticule d3 emits, the
/// land filled with a hairline border clamped at the horizon, and the
/// recentering spring — critically damped, the ~450 ms settle, the
/// globe never swinging past its country. The drag turns the globe
/// freely, as the original's lets when there is no list to step
/// through; a tap centers the exit's country again.

// ---------------------------------------------------------------------------
// The world topology (WorldTopology.kt, ported).
// ---------------------------------------------------------------------------

/// One country from the world topology: its ISO-3166-1 numeric id
/// (zero padded, e.g. "840" is the USA) and its outline rings in lon/lat
/// degrees. Each ring is a packed array of [lon0, lat0, lon1, lat1, ...]
/// and is closed (first point equals last point). MultiPolygon countries
/// contribute all of their rings, flattened.
class WorldCountryShape {
  const WorldCountryShape(this.isoNumeric, this.rings);

  final String isoNumeric;
  final List<Float32List> rings;
}

/// The world map decoded from quantized TopoJSON (world-110m.json in
/// assets). Only `objects.countries` is decoded; `land` and `bbox` are
/// ignored.
///
/// TopoJSON stores shared borders once as delta-encoded quantized integer
/// arcs; polygons reference arcs by index, with a negative index i meaning
/// arc ~i traversed in reverse.
class WorldTopology {
  const WorldTopology(this.countries);

  final List<WorldCountryShape> countries;

  /// The decoded topology for the app's asset, read once per run: the
  /// decode walks the whole asset (the original does it off the main
  /// thread so opening the sheet does not drop frames; [compute] keeps
  /// that here), and the result is immutable, so the next open reads
  /// the same map from the cache.
  static Future<WorldTopology?> load() {
    _loaded ??= () async {
      try {
        final json =
            await rootBundle.loadString('assets/world-110m.json');
        return await compute(_decodeJson, json);
      } on Exception {
        return null;
      }
    }();
    return _loaded!;
  }

  static Future<WorldTopology?>? _loaded;

  static WorldTopology? _decodeJson(String json) {
    try {
      return WorldTopology.decode(json);
    } on Exception {
      return null;
    }
  }

  factory WorldTopology.decode(String json) {
    final root = jsonDecode(json) as Map<String, Object?>;

    final transform = root['transform'] as Map<String, Object?>;
    final scale = (transform['scale'] as List<Object?>).cast<num>();
    final translate = (transform['translate'] as List<Object?>).cast<num>();
    final scaleX = scale[0].toDouble();
    final scaleY = scale[1].toDouble();
    final translateX = translate[0].toDouble();
    final translateY = translate[1].toDouble();

    // Decode every arc once. Each arc is a list of [x, y] integer points
    // where the first point is absolute (quantized) and every later point
    // is a delta; the running sums dequantize to degrees as
    // lon = x * scale[0] + translate[0], lat = y * scale[1] + translate[1].
    final arcsJson = root['arcs'] as List<Object?>;
    final arcs = <Float32List>[];
    for (final arc in arcsJson) {
      final points = arc as List<Object?>;
      final packed = Float32List(points.length * 2);
      var x = 0;
      var y = 0;
      for (var j = 0; j < points.length; j++) {
        final p = points[j] as List<Object?>;
        x += p[0] as int;
        y += p[1] as int;
        packed[2 * j] = x * scaleX + translateX;
        packed[2 * j + 1] = y * scaleY + translateY;
      }
      arcs.add(packed);
    }

    final geometries = ((root['objects'] as Map)['countries']
            as Map)['geometries'] as List<Object?>;
    final countries = <WorldCountryShape>[];
    for (final element in geometries) {
      final geometry = element as Map<String, Object?>;
      final id = geometry['id'] as String? ?? '';
      final arcIndexes = geometry['arcs'] as List<Object?>;
      final rings = switch (geometry['type'] as String) {
        // a Polygon is a list of rings, each a list of arc indexes
        'Polygon' => [
            for (final ring in arcIndexes) _stitchRing(ring as List, arcs),
          ],
        // a MultiPolygon is a list of polygons
        'MultiPolygon' => [
            for (final polygon in arcIndexes)
              for (final ring in polygon as List)
                _stitchRing(ring as List, arcs),
          ],
        _ => const <Float32List>[],
      };
      countries.add(WorldCountryShape(id, rings));
    }
    return WorldTopology(countries);
  }

  /// Concatenates the referenced arcs into one closed ring. A negative
  /// index i references arc ~i reversed. After orientation, each arc's
  /// first point equals the previous arc's last point, so the duplicate
  /// is dropped when stitching.
  static Float32List _stitchRing(
      List<Object?> arcIndexes, List<Float32List> arcs) {
    var pointCount = 0;
    for (final element in arcIndexes) {
      final index = element as int;
      pointCount += arcs[index >= 0 ? index : ~index].length ~/ 2;
    }
    pointCount -= arcIndexes.length - 1;
    final ring = Float32List(pointCount * 2);
    var write = 0;
    for (var k = 0; k < arcIndexes.length; k++) {
      final index = arcIndexes[k] as int;
      final skipSharedEndpoint = k > 0;
      if (index >= 0) {
        final arc = arcs[index];
        final last = arc.length ~/ 2 - 1;
        final from = skipSharedEndpoint ? 1 : 0;
        for (var p = from; p <= last; p++) {
          ring[write++] = arc[2 * p];
          ring[write++] = arc[2 * p + 1];
        }
      } else {
        final arc = arcs[~index];
        final last = arc.length ~/ 2 - 1;
        final from = skipSharedEndpoint ? last - 1 : last;
        for (var p = from; p >= 0; p--) {
          ring[write++] = arc[2 * p];
          ring[write++] = arc[2 * p + 1];
        }
      }
    }
    return ring;
  }
}

// ---------------------------------------------------------------------------
// The projection (GlobeGeometry.kt, ported).
// ---------------------------------------------------------------------------

/// A point in the 600x600 virtual drawing space.
class GlobePoint {
  const GlobePoint(this.x, this.y);
  final double x;
  final double y;
}

/// Orthographic globe projection math, a faithful port of the web globe
/// (d3.geoOrthographic with clipAngle 90, see ur.io Globe.jsx). Everything
/// is in a 600x600 virtual space with the globe centered at (300, 300); the
/// painter maps virtual space to its canvas.
///
/// Rotation is the d3 `projection.rotate([lambda, phi])` convention,
/// degrees: the globe is rotated by (+lambda, +phi), so the point centered
/// on screen is (lon = -lambda, lat = -phi).
abstract final class GlobeGeometry {
  static const virtualSize = 600.0;
  static const center = 300.0;

  static const _degToRad = math.pi / 180.0;

  /// Projects (lon, lat) under rotation (rotLambda, rotPhi) at the given
  /// scale (globe radius in virtual px). Returns null for points on the
  /// back hemisphere (angular distance to the view center greater than 90
  /// degrees), matching d3 clipAngle(90).
  static GlobePoint? project(
    double lonDeg,
    double latDeg,
    double rotLambdaDeg,
    double rotPhiDeg,
    double scale,
  ) {
    if (rotateTowardViewer(lonDeg, latDeg, rotLambdaDeg, rotPhiDeg) < 0) {
      return null;
    }
    final right = rotateRight(lonDeg, latDeg, rotLambdaDeg);
    final up = rotateUp(lonDeg, latDeg, rotLambdaDeg, rotPhiDeg);
    return GlobePoint(center + scale * right, center - scale * up);
  }

  /// Like [project], but never null: back-hemisphere points are clamped to
  /// the silhouette circle of radius [scale] in their azimuthal direction,
  /// so polygon fills that cross the horizon stay on the visible disk.
  /// The exact antipode of the view center has no direction; it clamps to
  /// (CENTER + scale, CENTER) deterministically.
  static GlobePoint projectClamped(
    double lonDeg,
    double latDeg,
    double rotLambdaDeg,
    double rotPhiDeg,
    double scale,
  ) {
    final towardViewer =
        rotateTowardViewer(lonDeg, latDeg, rotLambdaDeg, rotPhiDeg);
    final right = rotateRight(lonDeg, latDeg, rotLambdaDeg);
    final up = rotateUp(lonDeg, latDeg, rotLambdaDeg, rotPhiDeg);
    if (towardViewer >= 0) {
      return GlobePoint(center + scale * right, center - scale * up);
    }
    final length = math.sqrt(right * right + up * up);
    if (length < 1e-9) {
      return GlobePoint(center + scale, center);
    }
    return GlobePoint(
      center + scale * right / length,
      center - scale * up / length,
    );
  }

  /// The rotation that centers (lon, lat) on screen: (-lon, -lat).
  static (double, double) rotationCentering(double lonDeg, double latDeg) =>
      (-lonDeg, -latDeg);

  /// Componentwise interpolation between two rotations with longitude
  /// taking the shorter way around (so 170 -> -170 passes through 180, not
  /// 0) and phi clamped to [-90, 90]. At t = 1 the answer is the target
  /// rotation with its longitude folded to the short way.
  static (double, double) lerpRotation(
    (double, double) from,
    (double, double) to,
    double t,
  ) {
    var deltaLambda = (to.$1 - from.$1) % 360.0;
    if (deltaLambda > 180) deltaLambda -= 360;
    if (deltaLambda < -180) deltaLambda += 360;
    return (
      from.$1 + deltaLambda * t,
      (from.$2 + (to.$2 - from.$2) * t).clamp(-90.0, 90.0),
    );
  }

  /// Drag sensitivity in degrees of rotation per virtual px of drag at the
  /// given scale. Web parity (Globe.jsx drag handler):
  ///
  ///     const k = width / projection.scale() / (3 * Math.PI);
  ///     projection.rotate([r[0] + event.dx * k, r[1] - event.dy * k]);
  ///
  /// At the initial scale 300, k = 2 / (3 * pi) = 0.21221 degrees per px,
  /// i.e. dragging across the full 600 px width turns the globe by ~127
  /// degrees. Callers apply +dx * k to lambda and -dy * k to phi.
  static double dragDegreesPerVirtualPx(double scale) =>
      virtualSize / scale / (3.0 * math.pi);

  /// Graticule polylines in lon/lat degrees, [lon0, lat0, lon1, lat1, ...],
  /// matching d3.geoGraticule() defaults: minor meridians every 10 degrees
  /// of lon (skipping multiples of 90) spanning lat -80..80, minor
  /// parallels every 10 degrees of lat from -80..80 (skipping the equator)
  /// spanning lon -180..180, major meridians at -180, -90, 0 and 90
  /// spanning the full lat range, and the equator as the single major
  /// parallel. Lines are sampled every 2.5 degrees (d3's default
  /// precision). Rotation-independent, computed once.
  static List<Float32List> graticule() => _graticule;

  /// Fit-center layout: the virtual space is scaled to the smaller canvas
  /// dimension and centered in both.
  static double unitFor(double canvasWidth, double canvasHeight) =>
      math.min(canvasWidth, canvasHeight) / virtualSize;

  /// A point in the 600-unit virtual space -> canvas px, fit-centered.
  static GlobePoint toCanvas(
    GlobePoint point,
    double canvasWidth,
    double canvasHeight,
  ) {
    final unit = unitFor(canvasWidth, canvasHeight);
    return GlobePoint(
      canvasWidth / 2 + (point.x - center) * unit,
      canvasHeight / 2 + (point.y - center) * unit,
    );
  }

  // Rotation, ported from d3-geo rotation.js rotateRadians(dl, dp, 0):
  // rotationLambda(dl) first adds dl to the longitude, then
  // rotationPhiGamma(dp, 0) takes the unit vector
  //     x = cos(lambda1) * cos(phi1)   // toward the viewer
  //     y = sin(lambda1) * cos(phi1)   // screen right
  //     z = sin(phi1)                  // screen up (north)
  // and returns [atan2(y, x * cos(dp) - z * sin(dp)),
  //              asin(z * cos(dp) + x * sin(dp))].
  // The orthographic raw projection of the rotated (lambda2, phi2) is
  //     [cos(phi2) * sin(lambda2), sin(phi2)] = (rotated y, rotated z)
  // and cos(angular distance to the view center) = cos(phi2) * cos(lambda2)
  // = rotated x, so the three component functions below are the whole
  // pipeline with no inverse trig.

  /// Rotated x: cosine of the angular distance to the view center.
  static double rotateTowardViewer(
    double lonDeg,
    double latDeg,
    double rotLambdaDeg,
    double rotPhiDeg,
  ) {
    final lambda = (lonDeg + rotLambdaDeg) * _degToRad;
    final phi = latDeg * _degToRad;
    final deltaPhi = rotPhiDeg * _degToRad;
    return math.cos(lambda) * math.cos(phi) * math.cos(deltaPhi) -
        math.sin(phi) * math.sin(deltaPhi);
  }

  /// Rotated y: the raw orthographic screen-right coordinate, [-1, 1].
  static double rotateRight(double lonDeg, double latDeg, double rotLambdaDeg) {
    final lambda = (lonDeg + rotLambdaDeg) * _degToRad;
    final phi = latDeg * _degToRad;
    return math.sin(lambda) * math.cos(phi);
  }

  /// Rotated z: the raw orthographic screen-up coordinate, [-1, 1].
  static double rotateUp(
    double lonDeg,
    double latDeg,
    double rotLambdaDeg,
    double rotPhiDeg,
  ) {
    final lambda = (lonDeg + rotLambdaDeg) * _degToRad;
    final phi = latDeg * _degToRad;
    final deltaPhi = rotPhiDeg * _degToRad;
    return math.sin(phi) * math.cos(deltaPhi) +
        math.cos(lambda) * math.cos(phi) * math.sin(deltaPhi);
  }

  // Graticule construction, ported from d3-geo graticule.js defaults:
  // extentMajor [[-180, -90 + eps], [180, 90 - eps]], extentMinor
  // [[-180, -80 - eps], [180, 80 + eps]], stepMinor [10, 10], stepMajor
  // [90, 360], precision 2.5.

  static const _graticuleEpsilon = 1e-6;
  static const _graticulePrecision = 2.5;

  static final List<Float32List> _graticule = _buildGraticule();

  static List<Float32List> _buildGraticule() {
    final lines = <Float32List>[];
    // major meridians every 90 degrees, pole to pole
    for (var lon = -180.0; lon < 180.0; lon += 90.0) {
      lines.add(
          _meridian(lon, -90.0 + _graticuleEpsilon, 90.0 - _graticuleEpsilon));
    }
    // the equator, the only major parallel
    lines.add(_parallel(0.0));
    // minor meridians every 10 degrees, spanning lat -80..80
    for (var lon = -180.0; lon < 180.0; lon += 10.0) {
      if ((lon % 90.0).abs() > _graticuleEpsilon) {
        lines.add(
            _meridian(lon, -80.0 - _graticuleEpsilon, 80.0 + _graticuleEpsilon));
      }
    }
    // minor parallels every 10 degrees from -80..80, skipping the equator
    for (var lat = -80.0; lat <= 80.0 + _graticuleEpsilon; lat += 10.0) {
      if (lat.abs() > _graticuleEpsilon) {
        lines.add(_parallel(lat));
      }
    }
    return lines;
  }

  /// Sample positions along [start, end] every [precision] degrees with
  /// d3 range semantics: start + i * step for i in
  /// 0 until ceil((end - eps - start) / step), then the exact end appended.
  static List<double> _sampleSpan(double start, double end) {
    final steps =
        ((end - _graticuleEpsilon - start) / _graticulePrecision).ceil();
    return [
      for (var i = 0; i <= steps; i++)
        if (i == steps) end else start + i * _graticulePrecision,
    ];
  }

  static Float32List _meridian(double lon, double latStart, double latEnd) {
    final lats = _sampleSpan(latStart, latEnd);
    final line = Float32List(lats.length * 2);
    for (var i = 0; i < lats.length; i++) {
      line[2 * i] = lon;
      line[2 * i + 1] = lats[i];
    }
    return line;
  }

  static Float32List _parallel(double lat) {
    final lons = _sampleSpan(-180.0, 180.0);
    final line = Float32List(lons.length * 2);
    for (var i = 0; i < lons.length; i++) {
      line[2 * i] = lons[i];
      line[2 * i + 1] = lat;
    }
    return line;
  }
}

// ---------------------------------------------------------------------------
// The country's light (the original's per-country palette).
// ---------------------------------------------------------------------------

/// The dot's color per country. The original reads the color out of its
/// SDK (`Sdk.getColorHex`), whose table is not in the open sources; the
/// light here comes from the same palette the original paints everything
/// else with (the Blue, Pink, Yellow, Green and Red ramps, their bright
/// fields), picked by a stable hash of the code — a country wears the
/// same color every time the globe draws it.
const _countryLights = <Color>[
  Color(0xFF638BFC), // Blue400
  Color(0xFF2A60FF), // Blue500
  Color(0xFFED8FFF), // Pink300
  Color(0xFFE974FE), // Pink400
  Color(0xFFEFF7BB), // Yellow200
  Color(0xFFE9F37D), // Yellow300
  Color(0xFF87FB67), // Green300
  Color(0xFF53F12A), // Green400
  Color(0xFFFF6C58), // Red400
  Color(0xFFA4C4F4), // Blue300
];

Color urCountryLight(String countryCode) {
  final code = countryCode.toLowerCase();
  if (code.isEmpty) return const Color(0xFF0099FF); // the web's neutral blue
  var h = 0;
  for (final c in code.codeUnits) {
    h = (h * 31 + c) & 0x7FFFFFFF;
  }
  return _countryLights[h % _countryLights.length];
}

/// The same color, darkened toward black for the selected dot's core, the
/// original's own factor (SELECTED_DOT_DARKEN 0.55), so the selection
/// reads at a glance without changing which country color it is.
Color urCountryDarkened(Color color) => Color.fromARGB(
      (color.a * 255).round(),
      (color.r * 255 * 0.55).round(),
      (color.g * 255 * 0.55).round(),
      (color.b * 255 * 0.55).round(),
    );

// ---------------------------------------------------------------------------
// The globe widget (ProviderGlobe.kt, ported).
// ---------------------------------------------------------------------------

// visual constants, matching the /ip globe on ur.io. All lengths are in
// the 600-unit virtual space.
const _graticuleColor = Color(0x60CCCCCC);
const _landStrokeWidth = 0.3;
const _graticuleStrokeWidth = 0.5;
const _dotRadius = 7.0;
// the selected country keeps its solid dot; the ring is an outline sitting
// a gap outside the dot's edge (radii are stroke centerlines)
const _selectedRingGap = 4.0;
const _selectedRingStroke = 1.5;
const _selectedRingRadius =
    _dotRadius + _selectedRingGap + _selectedRingStroke / 2;
// The sphere is sized to fit its box with room for the ring at the limb,
// so the globe never paints outside the component.
const _globeScale = 300.0 - _dotRadius - _selectedRingGap - _selectedRingStroke;
// the component is wider than it is tall; the globe fits to the smaller
// dimension (the height here) and centers, so it is never cropped
const _globeHeightFraction = 0.75;
const _globeAspect = 1 / _globeHeightFraction;

/// The land and the graticule, painted: the sphere's fill, the countries
/// drawn whole, the lines over them, and the one dot with its ring.
class _UrGlobePainter extends CustomPainter {
  const _UrGlobePainter({
    required this.topology,
    required this.lambda,
    required this.phi,
    required this.exitLon,
    required this.exitLat,
    required this.exitColor,
    required this.zoom,
  });

  final WorldTopology? topology;
  final double lambda;
  final double phi;
  final double? exitLon;
  final double? exitLat;
  final Color exitColor;

  /// The camera's own step toward the exit's country: 1 the whole
  /// sphere, deeper when the country is small. The dot and its ring
  /// keep the screen's own size; the sphere and its land grow past the
  /// frame, the way a closer camera leaves the limb outside it.
  final double zoom;

  @override
  void paint(Canvas canvas, Size size) {
    final unit = GlobeGeometry.unitFor(size.width, size.height);
    final scale = _globeScale * zoom;

    // the sphere
    canvas.drawCircle(
      Offset(size.width / 2, size.height / 2),
      scale * unit,
      Paint()..color = const Color(0xFF101010),
    );

    // land: filled countries with a hairline border, clamped at the horizon
    final landFill = Paint()..color = const Color(0xFFF8F8F8);
    final landLine = Paint()
      ..color = const Color(0xFF101010)
      ..style = PaintingStyle.stroke
      ..strokeWidth = _landStrokeWidth * unit;
    final topo = topology;
    if (topo != null) {
      for (final country in topo.countries) {
        for (final ring in country.rings) {
          final path = Path();
          var anyVisible = false;
          var started = false;
          var i = 0;
          while (i + 1 < ring.length) {
            final lon = ring[i].toDouble();
            final lat = ring[i + 1].toDouble();
            if (GlobeGeometry.rotateTowardViewer(lon, lat, lambda, phi) >= 0) {
              anyVisible = true;
            }
            final point = GlobeGeometry.projectClamped(
                lon, lat, lambda, phi, scale);
            final mapped =
                GlobeGeometry.toCanvas(point, size.width, size.height);
            if (started) {
              path.lineTo(mapped.x, mapped.y);
            } else {
              path.moveTo(mapped.x, mapped.y);
              started = true;
            }
            i += 2;
          }
          if (anyVisible) {
            path.close();
            canvas.drawPath(path, landFill);
            canvas.drawPath(path, landLine);
          }
        }
      }
    }

    // graticule over the land, as on the web; broken wherever it crosses
    // the horizon, so the back half is never a chord across the sphere
    final grate = Paint()
      ..color = _graticuleColor
      ..style = PaintingStyle.stroke
      ..strokeWidth = _graticuleStrokeWidth * unit;
    for (final line in GlobeGeometry.graticule()) {
      Path? path;
      var i = 0;
      while (i + 1 < line.length) {
        final point = GlobeGeometry.project(
          line[i].toDouble(),
          line[i + 1].toDouble(),
          lambda,
          phi,
          scale,
        );
        if (point == null) {
          if (path != null) canvas.drawPath(path, grate);
          path = null;
        } else {
          final mapped = GlobeGeometry.toCanvas(point, size.width, size.height);
          if (path == null) {
            path = Path()..moveTo(mapped.x, mapped.y);
          } else {
            path.lineTo(mapped.x, mapped.y);
          }
        }
        i += 2;
      }
      if (path != null) canvas.drawPath(path, grate);
    }

    // the exit's dot, the selected one of the original: the darkened core
    // inside its own full-strength ring, so the country reads at a glance
    final lon = exitLon;
    final lat = exitLat;
    if (lon != null && lat != null) {
      final point = GlobeGeometry.project(lon, lat, lambda, phi, scale);
      if (point != null) {
        final c = GlobeGeometry.toCanvas(point, size.width, size.height);
        canvas.drawCircle(
          Offset(c.x, c.y),
          _dotRadius * unit,
          Paint()..color = urCountryDarkened(exitColor),
        );
        canvas.drawCircle(
          Offset(c.x, c.y),
          _selectedRingRadius * unit,
          Paint()
            ..color = exitColor
            ..style = PaintingStyle.stroke
            ..strokeWidth = _selectedRingStroke * unit,
        );
      }
    }
  }

  @override
  bool shouldRepaint(_UrGlobePainter old) =>
      old.lambda != lambda ||
      old.phi != phi ||
      old.exitLon != exitLon ||
      old.exitLat != exitLat ||
      old.exitColor != exitColor ||
      old.zoom != zoom ||
      old.topology != topology;
}

/// The globe itself: the topology read in the background, the rotation two
/// unbounded controllers drive in degrees (drag adds on top), and the
/// recentering spring that folds the drag back in and settles the exit's
/// country under the dot — the original's own spring, critically damped at
/// the low stiffness, the ~450 ms settle, no swing past.
class UrGlobe extends StatefulWidget {
  const UrGlobe({super.key, required this.exitCountryCode, this.still = false});

  /// The alpha-2 code the tunnel's exit stands in; empty when nothing is
  /// connected, and the globe rests wherever the user left it.
  final String exitCountryCode;

  /// The battery saver's own quiet: [still] skips the settle and snaps
  /// instead, so a still globe never animates.
  final bool still;

  @override
  State<UrGlobe> createState() => _UrGlobeState();
}

class _UrGlobeState extends State<UrGlobe> with TickerProviderStateMixin {
  WorldTopology? _topology;
  double? _exitLon;
  double? _exitLat;

  // The rotation in degrees, each axis its own unbounded controller; the
  // drag offsets ride on top of the animated values.
  late final AnimationController _lambdaC =
      AnimationController.unbounded(vsync: this);
  late final AnimationController _phiC =
      AnimationController.unbounded(vsync: this);
  double _dragLambda = 0;
  double _dragPhi = 0;

  /// The camera's own distance: 1 the whole sphere, deeper over the
  /// small countries. The same critically damped spring drives it.
  late final AnimationController _zoomC =
      AnimationController.unbounded(vsync: this);

  /// The recentering and the zoom ride one spring: the original's own,
  /// critically damped at the low stiffness — the ~450 ms settle, no
  /// swing past.
  static final SpringDescription _globeSpring =
      SpringDescription.withDampingRatio(mass: 1, stiffness: 200, ratio: 1.0);

  @override
  void initState() {
    super.initState();
    _zoomC.value = 1;
    WorldTopology.load().then((t) {
      if (mounted) {
        setState(() => _topology = t);
        // the country's own span walks the zoom once the map is in hand
        _zoomTo(_zoomTarget());
      }
    });
    _setExitTarget();
  }

  @override
  void didUpdateWidget(UrGlobe old) {
    super.didUpdateWidget(old);
    if (old.exitCountryCode != widget.exitCountryCode) {
      _setExitTarget();
    }
  }

  /// Where the globe belongs: the exit country's centroid. A code the
  /// tables miss leaves the globe where it stands.
  void _setExitTarget() {
    final code = widget.exitCountryCode.toLowerCase();
    final c = urCountryCentroids[code];
    if (!mounted) return;
    setState(() {
      _exitLon = c?.$1;
      _exitLat = c?.$2;
    });
    if (c != null) _recenter(c.$1, c.$2);
    _zoomTo(_zoomTarget());
  }

  /// Where the camera stands: the whole sphere while the tunnel rests,
  /// and over the exit's country a step the country's own span asks
  /// for — the country reads about a third of the visible half, so a
  /// small one steps deep and a wide one stays where it is. No shape
  /// in hand yet (the map still walks in) takes the plain step-in.
  double _zoomTarget() {
    final code = widget.exitCountryCode.toLowerCase();
    if (code.isEmpty || _exitLon == null || _exitLat == null) return 1;
    final topo = _topology;
    final radius = topo == null ? null : _countrySpanDeg(topo, code);
    if (radius == null || radius <= 0) return 2.4;
    // the visible half-span is asin(1 / zoom): solve for the zoom that
    // makes the country a third of it
    final half = (radius / 0.34).clamp(1.0, 80.0) * math.pi / 180.0;
    final zoom = 1.0 / math.sin(half);
    return zoom.clamp(1.0, 8.0).toDouble();
  }

  /// The country's own span in degrees: the farthest shape point from
  /// its centroid, the territories an ocean away left out of the fit.
  double? _countrySpanDeg(WorldTopology topo, String code) {
    final lower = code.toLowerCase();
    String? numeric;
    for (final entry in urIsoNumericToAlpha2.entries) {
      if (entry.value == lower) {
        numeric = entry.key;
        break;
      }
    }
    if (numeric == null) return null;
    WorldCountryShape? shape;
    for (final country in topo.countries) {
      if (country.isoNumeric == numeric) {
        shape = country;
        break;
      }
    }
    final lon = _exitLon;
    final lat = _exitLat;
    if (shape == null || lon == null || lat == null) return null;
    var far = 0.0;
    for (final ring in shape.rings) {
      var i = 0;
      while (i + 1 < ring.length) {
        final d = _angleBetween(
          lon,
          lat,
          ring[i].toDouble(),
          ring[i + 1].toDouble(),
        );
        if (d > far && d < 30) far = d;
        i += 2;
      }
    }
    return far;
  }

  /// The great-circle angle between two lon/lat points, in degrees.
  static double _angleBetween(
    double lon1,
    double lat1,
    double lon2,
    double lat2,
  ) {
    final p1 = lat1 * math.pi / 180.0;
    final p2 = lat2 * math.pi / 180.0;
    final dl = (lon2 - lon1) * math.pi / 180.0;
    final c = math.sin(p1) * math.sin(p2) +
        math.cos(p1) * math.cos(p2) * math.cos(dl);
    return math.acos(c.clamp(-1.0, 1.0)) * 180.0 / math.pi;
  }

  /// The camera's walk: the same critically damped spring, no swing
  /// past, snapping when the battery saver holds the motion still.
  void _zoomTo(double target) {
    _zoomC.stop();
    final from = _zoomC.value;
    if (widget.still) {
      _zoomC.value = target;
      return;
    }
    _zoomC.animateWith(SpringSimulation(_globeSpring, from, target, 0));
  }

  /// The recentering: fold the drag into the animated rotation, resolve the
  /// target to its nearest equivalent angle so the globe spins the short
  /// way around, then run the original's spring — critically damped, the
  /// low stiffness, no overshoot — over both rotations at once.
  void _recenter(double lon, double lat) {
    final (toLambda, toPhi) = GlobeGeometry.lerpRotation(
        _rotation, GlobeGeometry.rotationCentering(lon, lat), 1);
    // fold any accumulated drag into the animated value so the
    // interpolation starts where the user left the globe
    _lambdaC.stop();
    _phiC.stop();
    final fromLambda = _lambdaC.value + _dragLambda;
    final fromPhi = (_phiC.value + _dragPhi).clamp(-90.0, 90.0);
    _lambdaC.value = fromLambda;
    _phiC.value = fromPhi;
    _dragLambda = 0;
    _dragPhi = 0;
    if (widget.still) {
      _lambdaC.value = toLambda;
      _phiC.value = toPhi;
      return;
    }
    // the same spring the original recenters with: StiffnessLow (200), the
    // critically damped NoBouncy curve — omega ~14 rad/s, the ~450 ms
    // settle, and the globe lands on its country without swinging past.
    final spring = _globeSpring;
    // the longitude walks the short way: the target resolved to its
    // nearest equivalent angle from where the globe stands now
    final targetLambda = _nearestAngle(fromLambda, toLambda);
    _lambdaC.animateWith(
      SpringSimulation(spring, fromLambda, targetLambda, 0),
    );
    _phiC.animateWith(
      SpringSimulation(spring, fromPhi, toPhi, 0),
    );
  }

  /// The equivalent of [target] within a half-turn of [from], so 170 walks
  /// to -170 through 180, not back through 0.
  static double _nearestAngle(double from, double target) {
    var delta = (target - from) % 360.0;
    if (delta > 180) delta -= 360;
    if (delta < -180) delta += 360;
    return from + delta;
  }

  /// The rotation now, in degrees: the controllers carry the animated
  /// rotation, the drag rides on top, phi never leaves its poles.
  (double, double) get _rotation => (
        _lambdaC.value + _dragLambda,
        (_phiC.value + _dragPhi).clamp(-90.0, 90.0),
      );

  @override
  void dispose() {
    _lambdaC.dispose();
    _phiC.dispose();
    _zoomC.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final color = urCountryLight(widget.exitCountryCode);
    return AspectRatio(
      aspectRatio: _globeAspect,
      child: ClipRect(
        child: GestureDetector(
          // The globe turns freely under the finger, the web's own
          // sensitivity: +dx * k on lambda, -dy * k on phi.
          onPanUpdate: (d) {
            final box = context.findRenderObject() as RenderBox;
            final unit = GlobeGeometry.unitFor(box.size.width, box.size.height);
            // the deeper the camera stands, the less a hand's span turns
            final k = GlobeGeometry.dragDegreesPerVirtualPx(
              _globeScale * _zoomC.value,
            );
            setState(() {
              _dragLambda += d.delta.dx / unit * k;
              _dragPhi = (_dragPhi - d.delta.dy / unit * k)
                  .clamp(-90.0, 90.0)
                  .toDouble();
            });
          },
          // A tap brings the exit's country back under the dot.
          onTap: () {
            final lon = _exitLon;
            final lat = _exitLat;
            if (lon != null && lat != null) _recenter(lon, lat);
          },
          child: AnimatedBuilder(
            animation: Listenable.merge([_lambdaC, _phiC, _zoomC]),
            builder: (context, _) {
              final (lambda, phi) = _rotation;
              return CustomPaint(
                painter: _UrGlobePainter(
                  topology: _topology,
                  lambda: lambda,
                  phi: phi,
                  exitLon: _exitLon,
                  exitLat: _exitLat,
                  exitColor: color,
                  zoom: _zoomC.value,
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}

// ---------------------------------------------------------------------------
// The globe card, the drawer's own seat for it.
// ---------------------------------------------------------------------------

/// The globe card in the drawer: the sphere with the connected country
/// under its ringed dot, and the exit's own place under it — the answer
/// to "which country is the tunnel in", whole and never cut.
class UrGlobeCard extends StatelessWidget {
  const UrGlobeCard({
    super.key,
    required this.exitCountryCode,
    required this.exitCity,
    required this.exitCountryName,
    required this.connected,
    this.still = false,
  });

  final String exitCountryCode;
  final String exitCity;
  final String exitCountryName;
  final bool connected;
  final bool still;

  @override
  Widget build(BuildContext context) {
    final l = AppLocalizations.of(context);
    final hasExit = exitCountryName.isNotEmpty;
    final color = urCountryLight(exitCountryCode);
    return Container(
      decoration: BoxDecoration(
        color: const Color(0xFF1C1C1C),
        borderRadius: BorderRadius.circular(12),
      ),
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 12),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  shape: BoxShape.circle,
                  color: connected ? color : const Color(0xFF989898),
                ),
              ),
              const SizedBox(width: 8),
              Expanded(
                child: Text(
                  connected ? l.urExitLocation : l.urNotConnectedMap,
                  style: const TextStyle(
                    fontSize: 13,
                    fontWeight: FontWeight.w600,
                    letterSpacing: 0.3,
                    color: Color(0xFF989898),
                  ),
                ),
              ),
            ],
          ),
          const SizedBox(height: 8),
          UrGlobe(exitCountryCode: exitCountryCode, still: still),
          const SizedBox(height: 10),
          // The place, whole: the city and the country wrap free — a long
          // name bends to its own line instead of wearing an ellipsis.
          Text(
            hasExit
                ? (exitCity.isNotEmpty ? '$exitCity, ' : '') + exitCountryName
                : l.urNoData,
            style: TextStyle(
              fontSize: 14.5,
              fontWeight: FontWeight.w600,
              height: 1.3,
              color: hasExit
                  ? const Color(0xFFF8F8F8)
                  : const Color(0xFF5A5A5A),
            ),
          ),
        ],
      ),
    );
  }
}
