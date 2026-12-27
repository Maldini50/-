import 'dart:async';
import 'package:adhan/adhan.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:geolocator/geolocator.dart';

import '../../../../core/theme/prayer_period.dart';
import '../../domain/prayer_times_state.dart';

class PrayerTimesNotifier extends Notifier<PrayerTimesState> {
  Timer? _ticker;
  Coordinates _coordinates = Coordinates(30.0444, 31.2357);
  String _cityLabel = 'القاهرة، مصر (افتراضي)';
  PrayerPeriod? _manualPeriodOverride;

  @override
  PrayerTimesState build() {
    ref.onDispose(() => _ticker?.cancel());
    _ticker = Timer.periodic(const Duration(seconds: 1), (_) => _recompute());
    return _computeState();
  }

  Future<void> refreshLocation() async {
    try {
      final enabled = await Geolocator.isLocationServiceEnabled();
      if (!enabled) return;

      var permission = await Geolocator.checkPermission();
      if (permission == LocationPermission.denied) {
        permission = await Geolocator.requestPermission();
      }
      if (permission == LocationPermission.denied ||
          permission == LocationPermission.deniedForever) {
        return;
      }

      final pos = await Geolocator.getCurrentPosition(
        locationSettings: const LocationSettings(accuracy: LocationAccuracy.low),
      );
      _coordinates = Coordinates(pos.latitude, pos.longitude);
      _cityLabel =
          'موقعك الحالي (${pos.latitude.toStringAsFixed(2)}°، ${pos.longitude.toStringAsFixed(2)}°)';
      _recompute();
    } catch (_) {}
  }

  void overridePeriod(PrayerPeriod? period) {
    _manualPeriodOverride = period;
    _recompute();
  }

  void _recompute() => state = _computeState();

  PrayerTimesState _computeState() {
    final now = DateTime.now();
    final params = CalculationMethod.egyptian.getParameters()
      ..madhab = Madhab.shafi;

    final today = PrayerTimes.today(_coordinates, params);
    final tomorrow = PrayerTimes(
      _coordinates,
      DateComponents.from(now.add(const Duration(days: 1))),
      params,
    );

    final currentPrayer = today.currentPrayer();
    final detectedPeriod = switch (currentPrayer) {
      Prayer.fajr => PrayerPeriod.fajr,
      Prayer.sunrise || Prayer.dhuhr => PrayerPeriod.duhaDhuhr,
      Prayer.asr => PrayerPeriod.asr,
      Prayer.maghrib => PrayerPeriod.maghrib,
      Prayer.isha || Prayer.none => PrayerPeriod.ishaNight,
    };

    final nextPrayer = today.nextPrayer();
    final (nextKey, nextName, nextTime) = switch (nextPrayer) {
      Prayer.fajr => ('fajr', 'الفجر', today.fajr),
      Prayer.sunrise => ('sunrise', 'الشروق', today.sunrise),
      Prayer.dhuhr => ('dhuhr', 'الظهر', today.dhuhr),
      Prayer.asr => ('asr', 'العصر', today.asr),
      Prayer.maghrib => ('maghrib', 'المغرب', today.maghrib),
      Prayer.isha => ('isha', 'العشاء', today.isha),
      Prayer.none => ('fajr', 'الفجر', tomorrow.fajr),
    };

    final diff = nextTime.difference(now);
    final countdown = diff.isNegative ? Duration.zero : diff;

    final entries = [
      PrayerEntry(key: 'fajr', name: 'الفجر', time: today.fajr, isNext: nextKey == 'fajr'),
      PrayerEntry(key: 'sunrise', name: 'الشروق', time: today.sunrise, isNext: nextKey == 'sunrise'),
      PrayerEntry(key: 'dhuhr', name: 'الظهر', time: today.dhuhr, isNext: nextKey == 'dhuhr'),
      PrayerEntry(key: 'asr', name: 'العصر', time: today.asr, isNext: nextKey == 'asr'),
      PrayerEntry(key: 'maghrib', name: 'المغرب', time: today.maghrib, isNext: nextKey == 'maghrib'),
      PrayerEntry(key: 'isha', name: 'العشاء', time: today.isha, isNext: nextKey == 'isha'),
    ];

    return PrayerTimesState(
      coordinates: _coordinates,
      cityLabel: _cityLabel,
      prayerTimes: today,
      entries: entries,
      nextPrayerName: nextName,
      nextPrayerTime: nextTime,
      countdown: countdown,
      activePeriod: _manualPeriodOverride ?? detectedPeriod,
      qiblaAngle: Qibla(_coordinates).direction,
      isPreviewOverride: _manualPeriodOverride != null,
    );
  }
}

final prayerTimesProvider =
    NotifierProvider<PrayerTimesNotifier, PrayerTimesState>(
  PrayerTimesNotifier.new,
);
