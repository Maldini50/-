import 'package:home_widget/home_widget.dart';
import 'package:intl/intl.dart';
import '../domain/prayer_times_state.dart';

class HomeWidgetSyncService {
  static const String _androidWidgetName = 'SakeenahPrayerWidgetProvider';
  static const String _iOSWidgetName = 'SakeenahPrayerWidget';

  static Future<void> sync(
    PrayerTimesState state, {
    String dailyAyah = 'أَلَا بِذِكْرِ اللَّهِ تَطْمَئِنُّ الْقُلُوبُ',
  }) async {
    final timeFormat = DateFormat('hh:mm a', 'ar');
    await HomeWidget.saveWidgetData<String>('next_prayer_name', state.nextPrayerName);
    await HomeWidget.saveWidgetData<String>('next_prayer_time', timeFormat.format(state.nextPrayerTime));
    await HomeWidget.saveWidgetData<String>('countdown', state.formattedCountdown);
    await HomeWidget.saveWidgetData<String>('city_label', state.cityLabel);
    await HomeWidget.saveWidgetData<String>('daily_ayah', dailyAyah);
    await HomeWidget.updateWidget(androidName: _androidWidgetName, iOSName: _iOSWidgetName);
  }
}
