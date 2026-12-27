enum PrayerPeriod {
  fajr('الفجر', 'سكينة الفجر وبداية النور'),
  duhaDhuhr('الضحى والظهر', 'صفاء النهار وهدوء الظهيرة'),
  asr('العصر', 'دفء الرمل وذكر الأصيل'),
  maghrib('المغرب', 'كهرمان الغروب وطمأنينة المساء'),
  ishaNight('العشاء والليل', 'هدوء الليل والوضع المريح للعين');

  const PrayerPeriod(this.label, this.moodSubtitle);
  final String label;
  final String moodSubtitle;

  bool get isDark => this == PrayerPeriod.ishaNight;
}
