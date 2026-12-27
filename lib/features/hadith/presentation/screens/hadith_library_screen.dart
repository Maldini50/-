import 'package:flutter/material.dart';
import '../../../../core/theme/sakeenah_palette.dart';
import '../../../../core/theme/sakeenah_theme.dart';

class HadithItem {
  const HadithItem({required this.id, required this.book, required this.topic, required this.text, required this.narrator, required this.grade, required this.explanation, required this.practicalStep});
  final String id;
  final String book;
  final String topic;
  final String text;
  final String narrator;
  final String grade;
  final String explanation;
  final String practicalStep;
}

const List<HadithItem> kHadithSeed = [
  HadithItem(id: 'h1', book: 'صحيح البخاري', topic: 'الإخلاص', text: 'إِنَّمَا الأَعْمَالُ بِالنِّيَّاتِ، وَإِنَّمَا لِكُلِّ امْرِئٍ مَا نَوَى.', narrator: 'عمر بن الخطاب رضي الله عنه', grade: 'متفق عليه', explanation: 'ميزان قبول العمل هو صدق النية لله.', practicalStep: 'جدّد نيتك قبل أي عمل يومي بسيط.'),
  HadithItem(id: 'h2', book: 'صحيح مسلم', topic: 'الطمأنينة', text: 'مَنْ سَلَكَ طَرِيقًا يَلْتَمِسُ فِيهِ عِلْمًا، سَهَّلَ اللَّهُ لَهُ بِهِ طَرِيقًا إِلَى الْجَنَّةِ.', narrator: 'أبو هريرة رضي الله عنه', grade: 'صحيح', explanation: 'فضل طلب العلم النافع وتيسير طريق الخير.', practicalStep: 'اقرأ اليوم تفسير آية واحدة.'),
  HadithItem(id: 'h3', book: 'صحيح البخاري', topic: 'الرحمة', text: 'الرَّاحِمُونَ يَرْحَمُهُمُ الرَّحْمَنُ، ارْحَمُوا مَنْ فِي الْأَرْضِ يَرْحَمْكُمْ مَنْ فِي السَّمَاءِ.', narrator: 'عبد الله بن عمرو رضي الله عنهما', grade: 'صحيح', explanation: 'الرحمة بالخلق سبب لنيل رحمة الله.', practicalStep: 'التمس عذراً اليوم لمن أخطأ في حقك.'),
  HadithItem(id: 'h4', book: 'الأربعون النووية', topic: 'حسن الخلق', text: 'لَا تَغْضَبْ.', narrator: 'أبو هريرة رضي الله عنه', grade: 'صحيح', explanation: 'كبح الغضب يحفظ القلب والعلاقات.', practicalStep: 'عند أول انفعال اليوم اصمت 10 ثوانٍ.'),
];

class HadithLibraryScreen extends StatefulWidget {
  const HadithLibraryScreen({super.key});
  @override
  State<HadithLibraryScreen> createState() => _HadithLibraryScreenState();
}

class _HadithLibraryScreenState extends State<HadithLibraryScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final p = context.sakeenah;
    final filtered = kHadithSeed.where((h) => _query.trim().isEmpty || h.text.contains(_query) || h.topic.contains(_query)).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('مكتبة الحديث')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
            child: TextField(onChanged: (v) => setState(() => _query = v), decoration: InputDecoration(hintText: 'ابحث في نص الحديث أو الموضوع...', prefixIcon: const Icon(Icons.search_rounded), filled: true, fillColor: p.surfaceElevated, border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none))),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
              itemCount: filtered.length,
              itemBuilder: (_, i) {
                final h = filtered[i];
                return Card(
                  margin: const EdgeInsets.only(bottom: 12),
                  child: Padding(
                    padding: const EdgeInsets.all(18),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.stretch,
                      children: [
                        Row(children: [Chip(label: Text(h.topic), visualDensity: VisualDensity.compact), const Spacer(), Text('${h.book} • ${h.grade}', style: TextStyle(fontSize: 11, color: p.textSecondary))]),
                        const SizedBox(height: 8),
                        Text('«${h.text}»', style: SakeenahTheme.quranTextStyle(fontSize: 21, color: p.textPrimary, height: 1.85)),
                        Text('الراوي: ${h.narrator}', style: TextStyle(fontSize: 12, color: p.textSecondary)),
                        const Divider(height: 20),
                        Text('الشرح: ${h.explanation}', style: const TextStyle(fontSize: 13)),
                        const SizedBox(height: 8),
                        Text('تطبيق عملي: ${h.practicalStep}', style: TextStyle(fontSize: 12, color: p.primary, fontWeight: FontWeight.w600)),
                      ],
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
