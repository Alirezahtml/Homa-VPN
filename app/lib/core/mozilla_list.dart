import 'dart:async';
import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart' show rootBundle;

import 'models.dart';

/// Mozilla's own server list, the way the app sees it whole.
///
/// The core reads the same list (Remote Settings' vpn-serverlist
/// collection, the one Firefox's built-in VPN reads) and keeps it cached
/// in its data folder; a network that keeps Mozilla's settings host away,
/// or a fresh install before the first connection, can leave it stale or
/// empty. This module fetches the list itself — through the tunnel when
/// the VPN stands, directly when it does not — and falls back to the
/// records of the day the app was built, bundled as an asset. Every
/// location it returns is really connectable: a place the core does not
/// know yet is offered by its exact server address (`proxy.server`), so
/// the tunnel stands on Mozilla's newest locations before the core's own
/// list has caught up.
class MozillaServerList {
  MozillaServerList._();

  /// The collection Firefox's built-in VPN reads its locations from: the
  /// records Mozilla's server operators keep current.
  static const fetchUrl =
      'https://firefox.settings.services.mozilla.com/v1/buckets/main/'
      'collections/vpn-serverlist/records';

  /// The bundled records of the day the app was built.
  static const snapshotAsset = 'assets/mozilla_servers.json';

  /// Tests set a fetch here; the page never reaches the network then.
  static Future<List<Location>> Function()? fetchOverride;

  /// The Firefox version the records' version gates are evaluated for —
  /// the same default the core keeps when product details cannot be read.
  /// Current Firefox accepts every record written for a released version.
  static const firefoxVersion = '160.0a1';

  /// Fetches Mozilla's current list. Throws when the fetch or the parse
  /// fails; the caller falls back to the bundled records.
  static Future<List<Location>> fetch({
    Duration timeout = const Duration(seconds: 10),
  }) async {
    final override = fetchOverride;
    if (override != null) return override();
    final client = HttpClient()..connectionTimeout = timeout;
    try {
      final request = await client.getUrl(Uri.parse(fetchUrl)).timeout(
        timeout,
      );
      request.headers.set(HttpHeaders.userAgentHeader, _userAgent);
      request.headers.set(HttpHeaders.acceptHeader, '*/*');
      final response = await request.close().timeout(timeout);
      if (response.statusCode != HttpStatus.ok) {
        throw HttpException(
          "Mozilla's server list answered HTTP ${response.statusCode}",
        );
      }
      final chunks = <int>[];
      var length = 0;
      await for (final chunk in response) {
        chunks.addAll(chunk);
        length += chunk.length;
        if (length > 4 << 20) {
          throw HttpException("Mozilla's server list answer is too large");
        }
      }
      final decoded = json.decode(utf8.decode(chunks));
      if (decoded is! Map) {
        throw const FormatException(
          "Mozilla's server list answer is not an object",
        );
      }
      return parseEnvelope(Map<String, Object?>.from(decoded));
    } finally {
      client.close(force: true);
    }
  }

  /// The records bundled at build time: the list the page shows when the
  /// fetch cannot reach Mozilla. Never throws.
  static Future<List<Location>> bundled() async {
    try {
      final raw = await rootBundle.loadString(snapshotAsset);
      final decoded = json.decode(raw);
      if (decoded is! Map) return const <Location>[];
      return parseEnvelope(Map<String, Object?>.from(decoded));
    } catch (_) {
      return const <Location>[];
    }
  }

  /// Parses Mozilla's records into the page's locations: the countries
  /// whose filter applies to a current Firefox, each with the first
  /// server that answers CONNECT — the way the core reads the list. The
  /// recommended location keeps its own code.
  static List<Location> parseEnvelope(Map<String, Object?> envelope) {
    final data = envelope['data'];
    final locations = <Location>[];
    if (data is! List) return locations;
    for (final raw in data) {
      if (raw is! Map) continue;
      final code = _str(raw['code']);
      final name = _str(raw['name']);
      if (code.isEmpty || name.isEmpty) continue;
      final expression = _str(raw['filter_expression']);
      if (expression.isNotEmpty && !_filterApplies(expression)) continue;
      final location = _firstConnectable(code, name, raw['cities']);
      if (location != null) locations.add(location);
    }
    return locations;
  }

  /// The first server that answers CONNECT, in the list's own order: the
  /// first city's first record that is not quarantined and speaks https
  /// CONNECT, as the core's own selection reads the list.
  static Location? _firstConnectable(String code, String name, Object? cities) {
    if (cities is! List) return null;
    for (final cityRaw in cities) {
      if (cityRaw is! Map) continue;
      final city = _str(cityRaw['name']);
      final servers = cityRaw['servers'];
      if (servers is! List) continue;
      for (final serverRaw in servers) {
        if (serverRaw is! Map) continue;
        if (serverRaw['quarantined'] == true) continue;
        final address = _connectAddress(serverRaw);
        if (address == null) continue;
        return Location.fromJson({
          'code': code,
          'name': name,
          'city': city,
          'server': address,
          'recommended': code.toUpperCase() == 'REC',
        });
      }
    }
    return null;
  }

  /// A server's address as the core dials it: `host:port`, the CONNECT
  /// protocol record's own host and port when the list gives them.
  static String? _connectAddress(Map server) {
    final host = _str(server['hostname']);
    if (host.isEmpty) return null;
    final port = _int(server['port']);
    final protocols = server['protocols'];
    if (protocols is List && protocols.isNotEmpty) {
      for (final proto in protocols) {
        if (proto is! Map) continue;
        if (_str(proto['name']) != 'connect') continue;
        final scheme = _str(proto['scheme']);
        if (scheme.isNotEmpty && scheme.toLowerCase() != 'https') continue;
        final protoHost = _str(proto['host']);
        final protoPort = _int(proto['port']);
        return '${protoHost.isEmpty ? host : protoHost}:'
            '${protoPort > 0 ? protoPort : (port > 0 ? port : 443)}';
      }
      return null;
    }
    // No protocol records: the server itself answers CONNECT, as Firefox
    // reads it — the server's port, 443 when the record omits it.
    return '$host:${port > 0 ? port : 443}';
  }

  /// Whether a record's Remote Settings filter applies. The collection
  /// uses a small JEXL subset — conjunctions of `env.version |
  /// versionCompare` terms and `env.country` equality terms. A term the
  /// subset does not name keeps the record: the point of this list is
  /// every place, and the worst case is one extra tile.
  static bool _filterApplies(String expression) {
    final expr = expression.trim();
    if (expr.contains('||')) return true;
    for (final rawTerm in expr.split('&&')) {
      final term = _unwrapParens(rawTerm.trim());
      if (term.isEmpty) continue;
      final version = _versionTerm.firstMatch(term);
      if (version != null) {
        final reference = version.group(2) ?? version.group(1) ?? '';
        final wanted = int.tryParse(version.group(4) ?? '') ?? 0;
        final got = compareFirefoxVersions(firefoxVersion, reference);
        if (!_compareInts(got, version.group(3) ?? '', wanted)) return false;
        continue;
      }
      final country = _countryTerm.firstMatch(term);
      if (country != null) {
        // A country gate is Mozilla's roll-out region for a record; the
        // app offers the list whole and lets the server have the say.
        continue;
      }
      // A term the subset does not name: keep the record.
    }
    return true;
  }

  static String _unwrapParens(String term) {
    var t = term;
    while (t.startsWith('(') && t.endsWith(')')) {
      t = t.substring(1, t.length - 1).trim();
    }
    return t;
  }

  static final _versionTerm = RegExp(
    r'''^env\.version\s*\|\s*versionCompare\(\s*(?:"([^"]*)"|'([^']*)')\s*\)\s*(<=|>=|===|!==|==|!=|<|>)\s*(-?\d+)$''',
  );
  static final _countryTerm = RegExp(
    r'''^env\.country\s*(===|!==|==|!=)\s*(?:"([^"]*)"|'([^']*)')$''',
  );

  /// Merges the core's locations with Mozilla's fresher ones: the core's
  /// list stands, a place Mozilla lists and the core does not know yet
  /// joins after. A place the page measured before keeps its figures
  /// when it moved from one list to the other.
  static List<Location> merge(
    List<Location> core,
    List<Location> mozilla, {
    List<Location> previous = const <Location>[],
  }) {
    final known = {for (final loc in core) loc.code.toUpperCase()};
    final measured = {for (final loc in previous) loc.code.toUpperCase(): loc};
    return [
      ...core,
      for (final loc in mozilla)
        if (!known.contains(loc.code.toUpperCase())) _carry(measured, loc),
    ];
  }

  static Location _carry(Map<String, Location> measured, Location fresh) {
    final old = measured[fresh.code.toUpperCase()];
    if (old == null || (!old.answered && old.pingError.isEmpty)) return fresh;
    return Location.fromJson({
      'code': fresh.code,
      'name': fresh.name,
      'city': fresh.city,
      'server': fresh.server,
      'recommended': fresh.recommended,
      'ping_ms': old.pingMs,
      'ping_error': old.pingError,
      'cached': old.cached,
    });
  }

  /// The User-Agent Firefox's built-in VPN sends, as the core does: the
  /// settings service answers any client, and the list reads the same.
  static const _userAgent =
      'Mozilla/5.0 (Windows NT 10.0; Win64; x64; rv:160.0) Gecko/20100101 Firefox/160.0';
}

/// Compares two Firefox version strings with the semantics of Mozilla's
/// nsIVersionComparator (the comparator the server list's version gates
/// run through): -1, 0, or 1. "160.0" is newer than "160.0a1" — a part's
/// missing text sorts after any text — and each part reads as a number,
/// its trailing text, and that text's own leading number.
int compareFirefoxVersions(String a, String b) {
  final aParts = a.split('.');
  final bParts = b.split('.');
  for (var i = 0; i < aParts.length || i < bParts.length; i++) {
    final ap = i < aParts.length ? aParts[i] : '';
    final bp = i < bParts.length ? bParts[i] : '';
    final c = _compareVersionPart(_parseVersionPart(ap), _parseVersionPart(bp));
    if (c != 0) return c;
  }
  return 0;
}

class _VersionPart {
  int numA = 0;
  String strB = '';
  bool hasB = false;
  int numC = 0;
  String extraD = '';
  bool hasD = false;
}

(int, String) _leadingInt(String s) {
  var end = 0;
  if (end < s.length && (s[end] == '-' || s[end] == '+')) end++;
  final digitsStart = end;
  while (end < s.length &&
      s.codeUnitAt(end) >= 0x30 &&
      s.codeUnitAt(end) <= 0x39) {
    end++;
  }
  if (end == digitsStart) return (0, s);
  return (int.tryParse(s.substring(0, end)) ?? 0, s.substring(end));
}

_VersionPart _parseVersionPart(String part) {
  final vp = _VersionPart();
  if (part.isEmpty) return vp;
  if (part == '*') {
    vp.numA = (1 << 31) - 1;
    return vp;
  }
  final (numA, rest) = _leadingInt(part);
  vp.numA = numA;
  if (rest.startsWith('+')) {
    vp.numA++;
    vp.strB = 'pre';
    vp.hasB = true;
    return vp;
  }
  if (rest.isEmpty) return vp;
  final idx = rest.indexOf(RegExp('[0-9+-]'));
  if (idx < 0) {
    vp.strB = rest;
    vp.hasB = true;
    return vp;
  }
  if (idx > 0) {
    vp.strB = rest.substring(0, idx);
    vp.hasB = true;
  }
  final (numC, extra) = _leadingInt(rest.substring(idx));
  vp.numC = numC;
  if (extra.isNotEmpty) {
    vp.extraD = extra;
    vp.hasD = true;
  }
  return vp;
}

int _compareVersionPart(_VersionPart a, _VersionPart b) {
  var c = _compareInt64(a.numA, b.numA);
  if (c != 0) return c;
  c = _compareOptionalString(a.strB, a.hasB, b.strB, b.hasB);
  if (c != 0) return c;
  c = _compareInt64(a.numC, b.numC);
  if (c != 0) return c;
  return _compareOptionalString(a.extraD, a.hasD, b.extraD, b.hasD);
}

int _compareInt64(int a, int b) => a < b ? -1 : (a > b ? 1 : 0);

// An absent string sorts after a present one: it is the newer side.
int _compareOptionalString(String a, bool hasA, String b, bool hasB) {
  if (!hasA && !hasB) return 0;
  if (!hasA) return 1;
  if (!hasB) return -1;
  return a.compareTo(b);
}

bool _compareInts(int got, String op, int want) {
  switch (op) {
    case '<':
      return got < want;
    case '<=':
      return got <= want;
    case '>':
      return got > want;
    case '>=':
      return got >= want;
    case '==':
    case '===':
      return got == want;
    case '!=':
    case '!==':
      return got != want;
  }
  return false;
}

String _str(Object? value) => value is String ? value : '';

int _int(Object? value) => value is num ? value.toInt() : 0;
