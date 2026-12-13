import 'dart:convert' show utf8;
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/services.dart' show rootBundle;
import 'package:flutter_svg/flutter_svg.dart';

import '../core/remote_flags.dart';

/// The country drawn as its own map wearing its flag — the marker the
/// home's maps put in the chosen country's place. The flag's art is
/// rasterized once per code and kept, so the painters (the flat map and
/// the UR globe) never wait on it: a frame asks [get], the first build
/// asks [load] and repaints when the raster answers.
///
/// The art comes from the flags the app carries in assets/flags; a
/// location the bundle misses is asked from the core ([RemoteFlags]),
/// the same source the rows' flags read. A code with no flag anywhere
/// answers null, and the map falls back to the lit country it always
/// drew.
abstract final class FlagMap {
  /// The rasters, by upper-case alpha-2 code; a null entry means the
  /// code has no flag (the read already failed), so the painter stops
  /// asking.
  static final Map<String, ui.Image?> _images = {};

  static final Map<String, Future<ui.Image?>> _pending = {};

  /// The flag's raster for [code] (upper-case alpha-2), or null while it
  /// loads or when the code has no flag.
  static ui.Image? get(String code) => _images[code.toUpperCase()];

  /// Reads [code]'s flag and rasterizes it once; the same future answers
  /// every ask until it lands.
  static Future<ui.Image?> load(String code) {
    final key = code.toUpperCase();
    if (key.length != 2) return Future.value();
    return _pending.putIfAbsent(key, () => _load(key));
  }

  /// Forgets [code]'s raster (nothing calls this today; the handful of
  /// codes a session picks are cheap to keep).
  static void forget(String code) {
    final key = code.toUpperCase();
    _pending.remove(key);
    _images.remove(key)?.dispose();
  }

  static Future<ui.Image?> _load(String key) async {
    try {
      final lower = key.toLowerCase();
      String svg;
      if (bundledFlags.contains(lower)) {
        svg = await rootBundle.loadString('assets/flags/$lower.svg');
      } else {
        final Uint8List? bytes = await RemoteFlags.load(lower);
        if (bytes == null) {
          _images[key] = null;
          return null;
        }
        svg = utf8.decode(bytes);
      }
      final info = await vg.loadPicture(SvgStringLoader(svg), null);
      // The raster stretches over the country's whole bounds, so it is
      // drawn wide enough for the biggest country a phone's map shows —
      // 640 across, the flag's own proportions kept.
      final w = info.size.width <= 0 ? 640.0 : info.size.width;
      final scale = 640.0 / w;
      final image = await info.picture.toImage(
        (w * scale).round().clamp(16, 1280),
        (info.size.height * scale).round().clamp(16, 1280),
      );
      info.picture.dispose();
      _images[key] = image;
      return image;
    } on Exception {
      _images[key] = null;
      return null;
    }
  }
}
