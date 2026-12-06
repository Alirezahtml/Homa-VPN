import 'dart:collection';

import 'android_core.dart' show InstalledApp;

/// The Iranian apps on the phone, found by themselves: the routing region's
/// own list (the core's, downloaded), packages that sit under Iran's own
/// domain — the TLD seat of the package's name, first or last — the known
/// services' names, and the apps whose name is written in Persian script.
///
/// Nothing here talks to the network: the list is the phone's own, and the
/// suggestion stays a suggestion — the page shows what was found and the
/// user picks. The middle `ir` of a package's name is not Iran's domain
/// (`com.smart.ir.remote`'s ir is the infrared), so only the TLD seats
/// count.
class IranianApps {
  IranianApps._();

  /// The known services' own words, matched inside the package's name,
  /// lowercase. Only names no other service carries: "alibaba" is left
  /// out (the shop's owner is not Iranian), "mci" is left out (too short
  /// a word to stand alone).
  static const _keywords = <String>[
    'snapp', // snapp, snappfood, snapptrip, snappbox, snappmarket, snappay
    'digikala', // digikala, digistyle, digipay's siblings
    'divar',
    'cafebazaar',
    'tap30', // the taxi's own package seat
    'tapsi',
    'torob',
    'basalam',
    'okala',
    'takhfifan',
    'sheypoor',
    'filimo',
    'namava',
    'aparat',
    'zarinpal',
    'blubank',
    'digipay',
    'azki',
    'neshan', // the map
    'balad', // the map
    'irancell',
    'mymci',
    'shatel',
    'mobinnet',
    'asiatech',
    'snappgroup',
  ];

  /// Whether [package] sits under Iran's own domain: its first or its last
  /// name's seat is exactly `ir` — `ir.cafebazaar.…`, `com.example.app.ir`.
  static bool packageUnderIr(String package) {
    final seats = package.toLowerCase().split('.');
    if (seats.isEmpty) return false;
    return seats.first == 'ir' || seats.last == 'ir';
  }

  /// Whether [package] carries one of the known services' words.
  static bool packageKnown(String package) {
    final p = package.toLowerCase();
    for (final word in _keywords) {
      if (p.contains(word)) return true;
    }
    return false;
  }

  /// Whether [text] is written in Persian script (the Arabic block and its
  /// presentation forms — Persian, Dari, and Urdu share the seat, which is
  /// the phone's own writing here).
  static bool persianScript(String text) {
    for (final rune in text.runes) {
      if ((rune >= 0x0600 && rune <= 0x06FF) ||
          (rune >= 0x0750 && rune <= 0x077F) ||
          (rune >= 0xFB50 && rune <= 0xFDFF) ||
          (rune >= 0xFE70 && rune <= 0xFEFF)) {
        return true;
      }
    }
    return false;
  }

  /// The packages of [apps] that look Iranian. The region's own list
  /// [suggested] counts whatever it carries on this phone; the phone's
  /// own launcher apps are asked by package and by name. The order never
  /// matters — the answer is a set.
  static LinkedHashSet<String> detect(
    Iterable<InstalledApp> apps, {
    Set<String> suggested = const {},
  }) {
    final found = LinkedHashSet<String>();
    for (final app in apps) {
      if (suggested.contains(app.package) ||
          (app.launcher &&
              (packageUnderIr(app.package) ||
                  packageKnown(app.package) ||
                  persianScript(app.label)))) {
        found.add(app.package);
      }
    }
    return found;
  }
}
