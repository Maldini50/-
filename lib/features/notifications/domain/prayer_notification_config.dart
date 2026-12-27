enum NotificationSoundMode {
  adhan('أذان كامل'),
  gentleChime('نغمة هادئة'),
  silent('صامت مع إشعار فقط'),
  disabled('معطّل');

  const NotificationSoundMode(this.label);
  final String label;
}

class PrayerNotificationConfig {
  const PrayerNotificationConfig({
    required this.prayerKey,
    required this.prayerName,
    this.mode = NotificationSoundMode.adhan,
    this.preReminderMinutes = 10,
    this.enablePreReminder = false,
  });

  final String prayerKey;
  final String prayerName;
  final NotificationSoundMode mode;
  final int preReminderMinutes;
  final bool enablePreReminder;

  PrayerNotificationConfig copyWith({NotificationSoundMode? mode, int? preReminderMinutes, bool? enablePreReminder}) {
    return PrayerNotificationConfig(
      prayerKey: prayerKey,
      prayerName: prayerName,
      mode: mode ?? this.mode,
      preReminderMinutes: preReminderMinutes ?? this.preReminderMinutes,
      enablePreReminder: enablePreReminder ?? this.enablePreReminder,
    );
  }
}
