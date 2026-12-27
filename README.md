# تطبيق سكينة (Sakeenah) — Flutter Islamic App

مشروع Flutter متكامل (Offline-First) مبني بمعمارية **Feature-First Clean Architecture** مع **Riverpod 3** و **go_router** و **Drift (SQLite)** و **adhan**.

## خطوات التشغيل السريع

```bash
flutter create .
flutter pub get
dart run build_runner build --delete-conflicting-outputs
flutter test
flutter run
```

## ملفات الأصول المطلوبة (للبيانات الكاملة)
- `assets/data/quran_hafs.json` — بيانات المصحف الكامل (114 سورة) لاستيرادها عبر `QuranDbSeeder`.
- `assets/data/adhkar_hisn.json` — حزمة أذكار حصن المسلم الكاملة.
- `assets/data/names_of_allah.json` — أسماء الله الحسنى الـ 99.
- `assets/fonts/KFGQPCUthmanTahaNaskh-Regular.ttf` — الخط العثماني المحلي (فعّل قسم `fonts:` في `pubspec.yaml`).
- `android/app/src/main/res/raw/adhan_makkah.mp3` — صوت الأذان الكامل.

## المسارات الجاهزة في التطبيق (`go_router`)
- `/` الرئيسية الذكية وحالة القلب
- `/quran` المصحف القارئ
- `/hifz` المراجعة الذكية للحفظ (`SM-2`)
- `/ayah-card` مصمم ومصدّر بطاقات الآيات الفنية
- `/adhkar` حصن المسلم والمسبحة التفاعلية
- `/qibla` بوصلة القبلة
- `/modules` استكشف الوحدات (تشغيل/إخفاء + دخول سريع لجميع الشاشات)
- `/audio` مشغل التلاوات الصوتية
- `/adhan-settings` تخصيص الأذان والجدولة في الخلفية
- `/journal` دفتر النعم والأدعية (`Drift`)
- `/zakat` حاسبة الزكاة الشاملة
- `/inheritance` حاسبة المواريث المبسطة والكفارات
- `/ramadan` وضع رمضان الشامل
- `/senior` وضع كبار السن وذوي الإعاقة
- `/names` موسوعة أسماء الله الحسنى
- `/hajj-umrah` دليل العمرة والحج بعداد الأشواط
- `/hadith` مكتبة الحديث والبحث
- `/seerah` الخط الزمني للسيرة النبوية
- `/kids` وضع الأطفال «براعم الإيمان»
- `/family` شجرة العادات الإيمانية وحلقة العائلة
- `/travel` وضع السفر الذكي والطائرة والمناطق القطبية
