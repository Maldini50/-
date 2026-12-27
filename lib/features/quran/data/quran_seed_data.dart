import '../domain/surah_model.dart';

const List<SurahItem> kQuranSeed = [
  SurahItem(
    id: 1,
    name: 'سورة الفاتحة',
    type: 'مكية',
    showBismillah: false,
    ayahs: [
      AyahItem(number: 1, text: 'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ'),
      AyahItem(number: 2, text: 'الْحَمْدُ لِلَّهِ رَبِّ الْعَالَمِينَ'),
      AyahItem(number: 3, text: 'الرَّحْمَٰنِ الرَّحِيمِ'),
      AyahItem(number: 4, text: 'مَالِكِ يَوْمِ الدِّينِ'),
      AyahItem(number: 5, text: 'إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ'),
      AyahItem(number: 6, text: 'اهْدِنَا الصِّرَاطَ الْمُسْتَقِيمَ'),
      AyahItem(number: 7, text: 'صِرَاطَ الَّذِينَ أَنْعَمْتَ عَلَيْهِمْ غَيْرِ الْمَغْضُوبِ عَلَيْهِمْ وَلَا الضَّالِّينَ'),
    ],
  ),
  SurahItem(
    id: 112,
    name: 'سورة الإخلاص',
    type: 'مكية',
    ayahs: [
      AyahItem(number: 1, text: 'قُلْ هُوَ اللَّهُ أَحَدٌ'),
      AyahItem(number: 2, text: 'اللَّهُ الصَّمَدُ'),
      AyahItem(number: 3, text: 'لَمْ يَلِدْ وَلَمْ يُولَدْ'),
      AyahItem(number: 4, text: 'وَلَمْ يَكُن لَّهُ كُفُوًا أَحَدٌ'),
    ],
  ),
  SurahItem(
    id: 113,
    name: 'سورة الفلق',
    type: 'مكية',
    ayahs: [
      AyahItem(number: 1, text: 'قُلْ أَعُوذُ بِرَبِّ الْفَلَقِ'),
      AyahItem(number: 2, text: 'مِن شَرِّ مَا خَلَقَ'),
      AyahItem(number: 3, text: 'وَمِن شَرِّ غَاسِقٍ إِذَا وَقَبَ'),
      AyahItem(number: 4, text: 'وَمِن شَرِّ النَّفَّاثَاتِ فِي الْعُقَدِ'),
      AyahItem(number: 5, text: 'وَمِن شَرِّ حَاسِدٍ إِذَا حَسَدَ'),
    ],
  ),
  SurahItem(
    id: 114,
    name: 'سورة الناس',
    type: 'مكية',
    ayahs: [
      AyahItem(number: 1, text: 'قُلْ أَعُوذُ بِرَبِّ النَّاسِ'),
      AyahItem(number: 2, text: 'مَلِكِ النَّاسِ'),
      AyahItem(number: 3, text: 'إِلَٰهِ النَّاسِ'),
      AyahItem(number: 4, text: 'مِن شَرِّ الْوَسْوَاسِ الْخَنَّاسِ'),
      AyahItem(number: 5, text: 'الَّذِي يُوَسْوِسُ فِي صُدُورِ النَّاسِ'),
      AyahItem(number: 6, text: 'مِنَ الْجِنَّةِ وَالنَّاسِ'),
    ],
  ),
];
