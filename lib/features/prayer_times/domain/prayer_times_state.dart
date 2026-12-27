import 'package:adhan/adhan.dart';
import '../../../core/theme/prayer_period.dart';

class PrayerEntry {
  const PrayerEntry({
    required this.key,
    required this.name,
    required this.time,
    required this.isNext,
  });

  final String key;
  final String name;
  final DateTime time;
  final bool isNext;
}

class PrayerTimesState {
  const PrayerTimesState({
    required this.coordinates,
    required this.cityLabel,
    required this.prayerTimes,
    required this.entries,
    required this.nextPrayerName,
    required this.nextPrayerTime,
    required this.countdown,
    required this.activePeriod,
    required this.qiblaAngle,
    this.isPreviewOverride = false,
  });

  final Coordinates coordinates;
  final String cityLabel;
  final PrayerTimes prayerTimes;
  final List<PrayerEntry> entries;
  final String nextPrayerName;
  final DateTime nextPrayerTime;
  final Duration countdown;
  final PrayerPeriod activePeriod;
  final double qiblaAngle;
  final bool isPreviewOverride;

  String get formattedCountdown {
    final hours = countdown.inHours.toString().padLeft(2, '0');
    final minutes = (countdown.inMinutes % 60).toString().padLeft(2, '0');
    final seconds = (countdown.inSeconds % 60).toString().padLeft(2, '0');
    return '$hours:$minutes:$seconds';
  }
}
