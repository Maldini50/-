import 'package:flutter/material.dart';

class HeartStateOption {
  const HeartStateOption({
    required this.id,
    required this.label,
    required this.icon,
    required this.ayah,
    required this.ayahSource,
    required this.dhikr,
    required this.dua,
    required this.propheticAdvice,
  });

  final String id;
  final String label;
  final IconData icon;
  final String ayah;
  final String ayahSource;
  final String dhikr;
  final String dua;
  final String propheticAdvice;
}

const List<HeartStateOption> kHeartStates = [
  HeartStateOption(
    id: 'anxious',
    label: 'قلق',
    icon: Icons.air_rounded,
    ayah: '﴿أَلَا بِذِكْرِ اللَّهِ تَطْمَئِنُّ الْقُلُوبُ﴾',
    ayahSource: 'الرعد: 28',
    dhikr: 'حسبي الله ونعم الوكيل (7 مرات)',
    dua: 'اللَّهُمَّ إِنِّي أَعُوذُ بِكَ مِنَ الْهَمِّ وَالْحَزَنِ، وَالْعَجْزِ وَالْكَسَلِ.',
    propheticAdvice: 'توضأ وصلِّ ركعتين بهدوء؛ كان النبي ﷺ إذا حزبه أمرٌ فزع إلى الصلاة.',
  ),
  HeartStateOption(
    id: 'sad',
    label: 'حزين',
    icon: Icons.cloud_outlined,
    ayah: '﴿فَإِنَّ مَعَ الْعُسْرِ يُسْرًا ۝ إِنَّ مَعَ الْعُسْرِ يُسْرًا﴾',
    ayahSource: 'الشرح: 5-6',
    dhikr: 'لا إله إلا أنت سبحانك إني كنت من الظالمين (10 مرات)',
    dua: 'إِنَّا لِلَّهِ وَإِنَّا إِلَيْهِ رَاجِعُونَ، اللَّهُمَّ أْجُرْنِي فِي مُصِيبَتِي وَاخْلُفْ لِي خَيْرًا مِنْهَا.',
    propheticAdvice: 'اسمح لنفسك بالهدوء وأخبر الله بما في قلبك في سجدة طويلة.',
  ),
  HeartStateOption(
    id: 'grateful',
    label: 'ممتن',
    icon: Icons.wb_sunny_outlined,
    ayah: '﴿لَئِن شَكَرْتُمْ لَأَزِيدَنَّكُمْ﴾',
    ayahSource: 'إبراهيم: 7',
    dhikr: 'الحمد لله حمداً كثيراً طيباً مباركاً فيه (3 مرات)',
    dua: 'اللَّهُمَّ مَا أَصْبَحَ بِي مِنْ نِعْمَةٍ فَمِنْكَ وَحْدَكَ لَا شَرِيكَ لَكَ.',
    propheticAdvice: 'دوّن نعمة واحدة صغيرة اليوم، وتصدق ولو بكلمة طيبة أو ابتسامة.',
  ),
  HeartStateOption(
    id: 'distracted',
    label: 'مشتت',
    icon: Icons.blur_on_rounded,
    ayah: '﴿وَإِمَّا يَنزَغَنَّكَ مِنَ الشَّيْطَانِ نَزْغٌ فَاسْتَعِذْ بِاللَّهِ﴾',
    ayahSource: 'الأعراف: 200',
    dhikr: 'أستغفر الله العظيم وأتوب إليه (33 مرة)',
    dua: 'يَا حَيُّ يَا قَيُّومُ بِرَحْمَتِكَ أَسْتَغِيثُ أَصْلِحْ لِي شَأْنِي كُلَّهُ.',
    propheticAdvice: 'أغلق الإشعارات 10 دقائق، وابدأ بأصغر طاعة متاحة الآن: صفحة واحدة من القرآن.',
  ),
  HeartStateOption(
    id: 'happy',
    label: 'سعيد',
    icon: Icons.sentiment_satisfied_rounded,
    ayah: '﴿قُلْ بِفَضْلِ اللَّهِ وَبِرَحْمَتِهِ فَبِذَٰلِكَ فَلْيَفْرَحُوا﴾',
    ayahSource: 'يونس: 58',
    dhikr: 'سبحان الله وبحمده، سبحان الله العظيم (10 مرات)',
    dua: 'اللَّهُمَّ أَدِمْ عَلَيْنَا نِعْمَتَكَ وَأَلْهِمْنَا شُكْرَهَا.',
    propheticAdvice: 'شارك فرحتك بدعوة صادقة لمن تحب بظهر الغيب.',
  ),
];
