import 'package:flutter/material.dart';

class ModuleRouteLink {
  const ModuleRouteLink(this.label, this.route);
  final String label;
  final String route;
}

class AppModuleItem {
  const AppModuleItem({
    required this.id,
    required this.title,
    required this.subtitle,
    required this.featureCount,
    required this.icon,
    required this.highlights,
    this.links = const [],
    this.isCore = false,
  });

  final String id;
  final String title;
  final String subtitle;
  final int featureCount;
  final IconData icon;
  final List<String> highlights;
  final List<ModuleRouteLink> links;
  final bool isCore;
}

const List<AppModuleItem> kAllSakeenahModules = [
  AppModuleItem(
    id: 'prayer_times',
    title: 'مواقيت الصلاة والأذان الذكي',
    subtitle: 'حساب فلكي محلي، وضع الخشوع، سجل حراري، وقبلة دقيقة',
    featureCount: 120,
    icon: Icons.access_time_rounded,
    isCore: true,
    highlights: [
      'حساب تلقائي/يدوي لكل الهيئات العالمية',
      'تخصيص مستقل للأذان والتنبيهات قبل وبعد الصلاة',
      'حساب الضحى والإشراق والثلث الأخير وأوقات النهي',
      'تكامل الويدجت والساعة الذكية',
    ],
    links: [
      ModuleRouteLink('إعدادات الأذان', '/adhan-settings'),
      ModuleRouteLink('بوصلة القبلة', '/qibla'),
      ModuleRouteLink('وضع السفر والطائرة', '/travel'),
    ],
  ),
  AppModuleItem(
    id: 'quran',
    title: 'المصحف الذكي وتدبر القرآن',
    subtitle: 'روايات متعددة، تفاسير، حفظ متباعد، وختمات مرنة',
    featureCount: 250,
    icon: Icons.menu_book_rounded,
    isCore: true,
    highlights: [
      'حفص وورش وقالون والدوري والسوسي مع تحكم بالتشكيل',
      'أكثر من 100 قارئ وتكرار النطاق ومؤقت نوم',
      'Spaced Repetition للحفظ مع إخفاء الكلمات',
      'إشارات مرجعية وملاحظات على كل آية',
    ],
    links: [
      ModuleRouteLink('المصحف القارئ', '/quran'),
      ModuleRouteLink('مراجعة الحفظ SM-2', '/hifz'),
      ModuleRouteLink('تلاوات صوتية', '/audio'),
      ModuleRouteLink('بطاقة آية', '/ayah-card'),
    ],
  ),
  AppModuleItem(
    id: 'adhkar',
    title: 'حصن المسلم والأذكار والمسبحة',
    subtitle: 'تخريج وفضل، مسبحة بالاهتزاز، ووضع العد بدون نظر',
    featureCount: 150,
    icon: Icons.spa_rounded,
    isCore: true,
    highlights: [
      'أذكار الصباح والمساء والنوم والصلاة والكرب',
      'مسبحة تفاعلية مع HapticFeedback وحفظ تلقائي',
      'أذكار صوتية بالخلفية مع شاشة القفل',
      'خريطة تحفيزية هادئة للتسبيح والاستغفار',
    ],
    links: [
      ModuleRouteLink('الأذكار والمسبحة', '/adhkar'),
      ModuleRouteLink('أسماء الله الحسنى', '/names'),
    ],
  ),
  AppModuleItem(
    id: 'sunnah_fiqh',
    title: 'السنة والحديث والسيرة والفقه',
    subtitle: 'الكتب التسعة، خط زمني للسيرة، ودليل العمرة والحج',
    featureCount: 150,
    icon: Icons.history_edu_rounded,
    highlights: [
      'مكتبة الكتب التسعة مع بحث وشرح مختصر',
      'حديث اليوم مع خطوة عملية قابلة للتطبيق',
      'سيرة نبوية تفاعلية على شكل Timeline',
      'عداد أشواط الطواف والسعي التفاعلي',
    ],
    links: [
      ModuleRouteLink('مكتبة الحديث', '/hadith'),
      ModuleRouteLink('السيرة النبوية', '/seerah'),
      ModuleRouteLink('دليل العمرة والحج', '/hajj-umrah'),
    ],
  ),
  AppModuleItem(
    id: 'calculators',
    title: 'الأدوات الإسلامية والحاسبات الذكية',
    subtitle: 'زكاة شاملة، مواريث شرعية، تقويم هجري، ومساجد قريبة',
    featureCount: 100,
    icon: Icons.calculate_rounded,
    highlights: [
      'حاسبة زكاة المال والذهب والأسهم والزروع',
      'حاسبة المواريث والكفارات وزكاة الفطر',
      'منبهات صيام الاثنين والخميس والأيام البيض',
      'باحث المساجد القريبة والمطاعم الحلال',
    ],
    links: [
      ModuleRouteLink('حاسبة الزكاة', '/zakat'),
      ModuleRouteLink('المواريث والكفارات', '/inheritance'),
    ],
  ),
  AppModuleItem(
    id: 'assistant',
    title: 'المساعد الإسلامي الذكي الموثوق',
    subtitle: 'مصادر معتمدة مع ذكر المرجع، وتوجيه للعلماء في الفتوى',
    featureCount: 50,
    icon: Icons.auto_awesome_rounded,
    highlights: [
      'تلخيص التفاسير وشرح غريب القرآن',
      'اقتراح أدعية مناسبة للحالة النفسية',
      'بناء خطة حفظ ومراجعة مخصصة',
      'رفض الإفتاء في المسائل المعقدة وتوجيه للجهات الرسمية',
    ],
    links: [
      ModuleRouteLink('دفتر النعم والأدعية', '/journal'),
    ],
  ),
  AppModuleItem(
    id: 'family_kids',
    title: 'العائلة، براعم الإيمان، والتحفيز',
    subtitle: 'حلقة العائلة، قصص للأطفال، وشجرة العادات الإيمانية',
    featureCount: 100,
    icon: Icons.family_restroom_rounded,
    highlights: [
      'متابعة لطيفة للختمة والصلاة مع العائلة',
      'ألعاب تعليمية للوضوء وأركان الإسلام للأطفال',
      'تحديات خير جماعية بدون تنافس سلبي',
      'ربط العادات اليومية بالسنن المهجورة',
    ],
    links: [
      ModuleRouteLink('براعم الإيمان', '/kids'),
      ModuleRouteLink('العائلة وشجرة العادات', '/family'),
    ],
  ),
  AppModuleItem(
    id: 'innovations',
    title: 'الإضافات المبتكرة الفريدة',
    subtitle: 'حالة القلب، السفر الذكي، رمضان، ودفتر النعم والأدعية',
    featureCount: 80,
    icon: Icons.favorite_outline_rounded,
    highlights: [
      'لوحة حالة القلب لآية ودعاء فوري حسب الشعور',
      'وضع السفر الذكي والطائرة والمناطق القطبية',
      'دفتر الامتنان وسجل الأدعية (مُجابة / قيد الدعاء)',
      'وضع كبار السن بخط ضخم وتباين عالٍ وإشعارات رحيمة',
    ],
    links: [
      ModuleRouteLink('وضع رمضان', '/ramadan'),
      ModuleRouteLink('وضع كبار السن', '/senior'),
      ModuleRouteLink('دفتر النعم والأدعية', '/journal'),
    ],
  ),
];
