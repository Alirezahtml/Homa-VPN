import 'package:flutter_test/flutter_test.dart';

import 'package:arman_vpn/core/models.dart';
import 'package:arman_vpn/core/mozilla_list.dart';

void main() {
  group('parseEnvelope', () {
    final envelope = {
      'data': [
        {
          'code': 'US',
          'name': 'United States',
          'filter_expression': 'env.version|versionCompare("151.0a1") >= 0',
          'cities': [
            {
              'code': 'us',
              'name': 'United States',
              'servers': [
                {'hostname': 'us.m1.fastly-masque.net', 'port': 2499},
              ],
            },
          ],
        },
        {
          // A record gated to an older Firefox: a current one drops it.
          'code': 'OL',
          'name': 'Old',
          'filter_expression': 'env.version|versionCompare("151.0a1") < 0',
          'cities': [
            {
              'name': 'Old',
              'servers': [
                {'hostname': 'old.example', 'port': 2499},
              ],
            },
          ],
        },
        {
          // A quarantined server gives way to the next one of its city.
          'code': 'DE',
          'name': 'Germany',
          'cities': [
            {
              'name': 'Berlin',
              'servers': [
                {'hostname': 'dead.example', 'port': 2499, 'quarantined': true},
                {'hostname': 'muc139.m1.fastly-masque.net', 'port': 2499},
              ],
            },
          ],
        },
        {
          // A CONNECT protocol record dials its own host and port.
          'code': 'FR',
          'name': 'France',
          'cities': [
            {
              'name': 'Paris',
              'servers': [
                {
                  'hostname': 'fr.example',
                  'port': 2499,
                  'protocols': [
                    {
                      'name': 'connect',
                      'host': 'connect.example',
                      'port': 8443,
                    },
                  ],
                },
              ],
            },
          ],
        },
        {
          // Protocols without a CONNECT record: nothing the core dials.
          'code': 'NL',
          'name': 'Netherlands',
          'cities': [
            {
              'name': 'Amsterdam',
              'servers': [
                {
                  'hostname': 'nl.example',
                  'port': 0,
                  'protocols': [
                    {'name': 'masque', 'host': 'h3.example', 'port': 443},
                  ],
                },
              ],
            },
          ],
        },
        {
          // A record with no servers at all has nothing to offer.
          'code': 'EM',
          'name': 'Empty',
          'cities': [
            {'name': 'Nowhere', 'servers': []},
          ],
        },
        {
          // The recommended location keeps its own code and flag.
          'code': 'REC',
          'name': 'Recommended',
          'cities': [
            {
              'name': 'Anycast',
              'servers': [
                {'hostname': 'p.m1.fastly-masque.net', 'port': 2499},
              ],
            },
          ],
        },
      ],
    };

    test('keeps the records a current Firefox accepts, drops the rest', () {
      final locations = MozillaServerList.parseEnvelope(envelope);
      final codes = locations.map((loc) => loc.code).toList();
      expect(codes, containsAll(['US', 'DE', 'FR', 'REC']));
      expect(codes, isNot(contains('OL')));
      expect(codes, isNot(contains('EM')));
    });

    test('the recommended place is flagged as such', () {
      final locations = MozillaServerList.parseEnvelope(envelope);
      expect(
        locations.where((loc) => loc.recommended).map((loc) => loc.code),
        ['REC'],
      );
    });

    test('a server carries its address as the core dials it', () {
      final byCode = {
        for (final loc in MozillaServerList.parseEnvelope(envelope))
          loc.code: loc,
      };
      expect(byCode['US']!.server, 'us.m1.fastly-masque.net:2499');
      expect(byCode['DE']!.server, 'muc139.m1.fastly-masque.net:2499');
      expect(byCode['DE']!.city, 'Berlin');
      expect(byCode['FR']!.server, 'connect.example:8443');
      expect(byCode.containsKey('NL'), isFalse);
    });

    test('a filter the subset does not name keeps the record', () {
      final locations = MozillaServerList.parseEnvelope({
        'data': [
          {
            'code': 'XX',
            'name': 'Anywhere',
            'filter_expression': 'env.locale == "fa" || env.version >= 1',
            'cities': [
              {
                'name': 'X',
                'servers': [
                  {'hostname': 'x.example'},
                ],
              },
            ],
          },
        ],
      });
      expect(locations.single.server, 'x.example:443');
    });

    test('an answer without records parses to none', () {
      expect(MozillaServerList.parseEnvelope({}), isEmpty);
      expect(MozillaServerList.parseEnvelope({'data': 'no'}), isEmpty);
    });
  });

  group('compareFirefoxVersions', () {
    test('the comparator reads like Mozilla\'s own', () {
      expect(compareFirefoxVersions('160.0', '160.0a1'), greaterThan(0));
      expect(compareFirefoxVersions('160.0a1', '160.0a1'), 0);
      expect(compareFirefoxVersions('158.0.1', '159.0'), lessThan(0));
      expect(compareFirefoxVersions('160.0a1', '151.0a1'), greaterThan(0));
      expect(compareFirefoxVersions('151.0a1', '160.0a1'), lessThan(0));
      expect(compareFirefoxVersions('1.0.1', '1.0'), greaterThan(0));
      expect(compareFirefoxVersions('1.0', '1'), 0);
    });
  });

  group('merge', () {
    final core = [
      Location.fromJson({'code': 'DE', 'name': 'Germany', 'ping_ms': 42}),
      Location.fromJson({'code': 'REC', 'name': 'Recommended'}),
    ];
    final mozilla = [
      Location.fromJson({'code': 'DE', 'name': 'Germany'}),
      Location.fromJson({'code': 'ZA', 'name': 'South Africa'}),
      Location.fromJson({'code': 'REC', 'name': 'Recommended'}),
    ];

    test("the core's list stands; Mozilla's new places join after", () {
      final merged = MozillaServerList.merge(core, mozilla);
      expect(merged.map((loc) => loc.code), ['DE', 'REC', 'ZA']);
    });

    test('a place measured before keeps its figures', () {
      final merged = MozillaServerList.merge(core, mozilla, previous: core);
      final de = merged.where((loc) => loc.code == 'DE').single;
      expect(de.pingMs, 42);
      final za = merged.where((loc) => loc.code == 'ZA').single;
      expect(za.pingMs, 0);
    });

    test('an empty core list keeps even the recommended place', () {
      final merged = MozillaServerList.merge(<Location>[], mozilla);
      expect(merged.map((loc) => loc.code), containsAll(['ZA', 'REC']));
    });
  });

  test('the bundled records of the day parse whole', () async {
    TestWidgetsFlutterBinding.ensureInitialized();
    final locations = await MozillaServerList.bundled();
    expect(locations.length, greaterThan(30));
    expect(locations.where((loc) => loc.recommended).length, 1);
    for (final loc in locations) {
      expect(loc.server, isNotEmpty);
      expect(loc.server, contains(':'));
    }
  });
}
