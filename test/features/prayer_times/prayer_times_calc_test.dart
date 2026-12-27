import 'package:adhan/adhan.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('مواقيت الصلاة للقاهرة مرتبة زمنياً', () {
    final cairo = Coordinates(30.0444, 31.2357);
    final params = CalculationMethod.egyptian.getParameters()..madhab = Madhab.shafi;
    final pt = PrayerTimes(cairo, DateComponents(2026, 12, 27), params);
    expect(pt.fajr.isBefore(pt.dhuhr), isTrue);
    expect(pt.dhuhr.isBefore(pt.maghrib), isTrue);
    expect(pt.maghrib.isBefore(pt.isha), isTrue);
  });

  test('اتجاه القبلة من القاهرة صحيح (~136 درجة)', () {
    expect(Qibla(Coordinates(30.0444, 31.2357)).direction, inInclusiveRange(130.0, 142.0));
  });
}
