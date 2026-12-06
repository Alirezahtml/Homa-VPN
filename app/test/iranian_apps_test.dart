import 'package:flutter_test/flutter_test.dart';
import 'package:arman_vpn/core/android_core.dart';
import 'package:arman_vpn/core/iranian_apps.dart';

InstalledApp app(String package, String label, {bool launcher = true}) =>
    InstalledApp(package, label, launcher: launcher);

void main() {
  test('the known services are found by their own words', () {
    expect(IranianApps.packageKnown('cab.snapp.passenger'), isTrue);
    expect(IranianApps.packageKnown('com.digikala.app'), isTrue);
    expect(IranianApps.packageKnown('ir.divar.divar'), isTrue);
    expect(IranianApps.packageKnown('com.google.android.maps'), isFalse);
    expect(IranianApps.packageKnown('com.example.copse'), isFalse);
  });

  test("Iran's own domain counts in the TLD seats only", () {
    expect(IranianApps.packageUnderIr('ir.cafebazaar.pishkhan'), isTrue);
    expect(IranianApps.packageUnderIr('com.example.app.ir'), isTrue);
    expect(IranianApps.packageUnderIr('IR.example.app'), isTrue);
    // the middle ir is the infrared, not the domain
    expect(IranianApps.packageUnderIr('com.smart.ir.remote'), isFalse);
    expect(IranianApps.packageUnderIr('com.example.airline'), isFalse);
  });

  test('the Persian-named apps are found by their script', () {
    expect(IranianApps.persianScript('بانک ملت'), isTrue);
    expect(IranianApps.persianScript('Snapp!'), isFalse);
    expect(IranianApps.persianScript('Maps'), isFalse);
  });

  test('detect walks the whole phone and answers a set', () {
    final apps = [
      app('cab.snapp.passenger', 'Snapp!'),
      app('com.tap30.tapsi', 'Tapsi'),
      app('ir.cafebazaar.pishkhan', 'کافه بازار'),
      app('com.somebank.mobile', 'بانک ملت'),
      app('com.example.app.ir', 'MyApp'),
      app('com.google.android.maps', 'Maps'),
      app('com.unknown.wordpad', 'Notes'),
      // the middle ir stays out — the infrared's seat
      app('com.smart.ir.remote', 'Remote'),
    ];
    final found = IranianApps.detect(apps);
    expect(found, containsAll(<String>[
      'cab.snapp.passenger',
      'com.tap30.tapsi',
      'ir.cafebazaar.pishkhan',
      'com.somebank.mobile',
      'com.example.app.ir',
    ]));
    expect(found, isNot(contains('com.google.android.maps')));
    expect(found, isNot(contains('com.unknown.wordpad')));
    expect(found, isNot(contains('com.smart.ir.remote')));
    expect(found.length, 5);
  });

  test('a Persian name without a launcher icon waits, not found alone', () {
    final apps = [
      app('com.system.persian', 'تنظیمات', launcher: false),
      app('com.system.latin', 'Settings', launcher: false),
    ];
    expect(IranianApps.detect(apps), isEmpty);
  });

  test('the region\'s own list counts whatever it carries on this phone', () {
    final apps = [
      app('com.regionlist.member', 'A Region Member'),
      app('com.system.quiet', 'تنظیمات', launcher: false),
    ];
    final found = IranianApps.detect(
      apps,
      suggested: {'com.regionlist.member', 'com.system.quiet'},
    );
    expect(found, {'com.regionlist.member', 'com.system.quiet'});
  });

  test('the engine answers whole; re-checking a chosen app is a no-op', () {
    // the dialog offers the phone's whole Iranian set, every row checked;
    // applying it toggles true — an app already chosen stays one choice
    final apps = [
      app('cab.snapp.passenger', 'Snapp!'),
      app('ir.bale.chat', 'بله'),
    ];
    final routing = AppRouting(
      onlyChosen: false,
      bypass: {'cab.snapp.passenger'},
      only: {},
      suggested: {},
    );
    final found = IranianApps.detect(apps, suggested: routing.suggested);
    expect(found, {'cab.snapp.passenger', 'ir.bale.chat'});
    for (final package in found) {
      routing.toggle(package, true);
    }
    expect(routing.chosenCount, 2);
    expect(routing.checked('cab.snapp.passenger'), isTrue);
    expect(routing.checked('ir.bale.chat'), isTrue);
  });
}
