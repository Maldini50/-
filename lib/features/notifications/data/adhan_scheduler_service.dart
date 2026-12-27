import 'package:adhan/adhan.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:shared_preferences/shared_preferences.dart';
import 'package:timezone/data/latest_all.dart' as tz;
import 'package:timezone/timezone.dart' as tz;
import 'package:workmanager/workmanager.dart';
import '../domain/prayer_notification_config.dart';

const String kRescheduleAdhanTask = 'sakeenah_reschedule_adhan_task';

@pragma('vm:entry-point')
void sakeenahCallbackDispatcher() {
  Workmanager().executeTask((task, inputData) async {
    if (task == kRescheduleAdhanTask) {
      final prefs = await SharedPreferences.getInstance();
      final lat = prefs.getDouble('saved_lat') ?? 30.0444;
      final lng = prefs.getDouble('saved_lng') ?? 31.2357;
      final service = AdhanSchedulerService();
      await service.initialize();
      await service.scheduleNextDays(coordinates: Coordinates(lat, lng), daysAhead: 3, prefs: prefs);
    }
    return Future.value(true);
  });
}

class AdhanSchedulerService {
  final FlutterLocalNotificationsPlugin _plugin = FlutterLocalNotificationsPlugin();
  static const _mercifulMessages = [
    'دقائق قليلة من السكينة بين يدي الله.',
    'اترك ما في يدك قليلاً؛ الصلاة طمأنينة للقلب.',
    'صفحة واحدة أو ركعتان بهدوء تكفي لتجديد يومك.',
  ];

  Future<void> initialize() async {
    tz.initializeTimeZones();
    const androidInit = AndroidInitializationSettings('@mipmap/ic_launcher');
    const darwinInit = DarwinInitializationSettings(requestAlertPermission: true, requestBadgePermission: true, requestSoundPermission: true);
    await _plugin.initialize(const InitializationSettings(android: androidInit, iOS: darwinInit));
  }

  Future<void> requestPermissions() async {
    await _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()?.requestNotificationsPermission();
    await _plugin.resolvePlatformSpecificImplementation<AndroidFlutterLocalNotificationsPlugin>()?.requestExactAlarmsPermission();
  }

  Future<void> registerBackgroundRefresh() async {
    await Workmanager().initialize(sakeenahCallbackDispatcher);
    await Workmanager().registerPeriodicTask(
      'sakeenah-daily-adhan-refresh',
      kRescheduleAdhanTask,
      frequency: const Duration(hours: 24),
      existingWorkPolicy: ExistingWorkPolicy.keep,
      constraints: Constraints(networkType: NetworkType.not_required, requiresBatteryNotLow: false),
    );
  }

  Future<void> scheduleNextDays({required Coordinates coordinates, required SharedPreferences prefs, int daysAhead = 3}) async {
    await _plugin.cancelAll();
    await prefs.setDouble('saved_lat', coordinates.latitude);
    await prefs.setDouble('saved_lng', coordinates.longitude);

    final params = CalculationMethod.egyptian.getParameters()..madhab = Madhab.shafi;
    final now = DateTime.now();
    const prayerKeys = [('fajr', 'الفجر'), ('dhuhr', 'الظهر'), ('asr', 'العصر'), ('maghrib', 'المغرب'), ('isha', 'العشاء')];
    int idCounter = 1000;

    for (int d = 0; d < daysAhead; d++) {
      final date = now.add(Duration(days: d));
      final pt = PrayerTimes(coordinates, DateComponents.from(date), params);
      final timesMap = {'fajr': pt.fajr, 'dhuhr': pt.dhuhr, 'asr': pt.asr, 'maghrib': pt.maghrib, 'isha': pt.isha};

      for (final (key, name) in prayerKeys) {
        final modeIndex = prefs.getInt('notif_mode_$key') ?? 0;
        final mode = NotificationSoundMode.values[modeIndex.clamp(0, NotificationSoundMode.values.length - 1)];
        if (mode == NotificationSoundMode.disabled) continue;

        final prayerTime = timesMap[key]!;
        if (prayerTime.isAfter(now)) {
          await _scheduleOne(id: idCounter++, title: 'حان وقت صلاة $name', body: _mercifulMessages[(d + idCounter) % _mercifulMessages.length], scheduledAt: prayerTime, mode: mode, payload: '/?prayer=$key');
        }
        final preEnabled = prefs.getBool('notif_pre_enabled_$key') ?? false;
        final preMins = prefs.getInt('notif_pre_mins_$key') ?? 10;
        if (preEnabled) {
          final preTime = prayerTime.subtract(Duration(minutes: preMins));
          if (preTime.isAfter(now)) {
            await _scheduleOne(id: idCounter++, title: 'بقي $preMins دقائق على صلاة $name', body: 'تهيأ بالوضوء والسكينة قبل الأذان.', scheduledAt: preTime, mode: NotificationSoundMode.gentleChime, payload: '/?prayer=$key');
          }
        }
      }
    }
  }

  Future<void> _scheduleOne({required int id, required String title, required String body, required DateTime scheduledAt, required NotificationSoundMode mode, required String payload}) async {
    final playSound = mode != NotificationSoundMode.silent;
    final channelId = switch (mode) {
      NotificationSoundMode.adhan => 'sakeenah_adhan_channel',
      NotificationSoundMode.gentleChime => 'sakeenah_gentle_channel',
      _ => 'sakeenah_silent_channel',
    };
    final androidDetails = AndroidNotificationDetails(
      channelId,
      'تنبيهات الصلاة والأذان',
      channelDescription: 'إشعارات مواقيت الصلاة والأذكار الهادئة',
      importance: Importance.high,
      priority: Priority.high,
      playSound: playSound,
      sound: mode == NotificationSoundMode.adhan ? const RawResourceAndroidNotificationSound('adhan_makkah') : null,
    );
    await _plugin.zonedSchedule(
      id,
      title,
      body,
      tz.TZDateTime.from(scheduledAt, tz.local),
      NotificationDetails(android: androidDetails, iOS: DarwinNotificationDetails(presentSound: playSound)),
      androidScheduleMode: AndroidScheduleMode.exactAllowWhileIdle,
      uiLocalNotificationDateInterpretation: UILocalNotificationDateInterpretation.absoluteTime,
      payload: payload,
    );
  }
}
