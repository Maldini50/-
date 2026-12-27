import 'package:flutter/material.dart';
import '../../../../core/theme/sakeenah_palette.dart';

class SeerahTimelineScreen extends StatelessWidget {
  const SeerahTimelineScreen({super.key});
  static const _events = [
    ('عام الفيل (571م)', 'مكة', 'المولد النبوي الشريف', 'وُلد النبي ﷺ في مكة وعُرف بالصادق الأمين.', 'الصدق والأمانة أساس التأثير.'),
    ('البعثة', 'مكة', 'نزول الوحي في غار حراء', 'بداية نزول القرآن الكريم.', 'الخلوة والتفكر الهادئ يهيّئان القلب للبصيرة.'),
    ('1 هـ', 'المدينة', 'الهجرة والمؤاخاة', 'تأسيس المسجد النبوي والمؤاخاة بين المهاجرين والأنصار.', 'التآخي يحوّل التحديات إلى نهضة.'),
    ('6 هـ', 'المدينة', 'صلح الحديبية', 'اتفاقية سلام وصفها القرآن بأنها فتح مبين.', 'الحكمة والنظر بعيد المدى أعظم أثراً من الاندفاع.'),
    ('8 هـ', 'المدينة', 'فتح مكة والعفو العام', 'دخل النبي ﷺ مكة متواضعاً وعفا عن أهلها.', 'أعلى مراتب القوة هي العفو عند المقدرة.'),
    ('10 هـ', 'المدينة', 'حجة الوداع', 'خطبة جامعة لحفظ الحقوق والمساواة.', 'كرامة الإنسان والعدل قيم خالدة.'),
  ];

  @override
  Widget build(BuildContext context) {
    final p = context.sakeenah;
    return Scaffold(
      appBar: AppBar(title: const Text('السيرة النبوية')),
      body: ListView.builder(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        itemCount: _events.length,
        itemBuilder: (_, i) {
          final (year, phase, title, summary, lesson) = _events[i];
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: Padding(
              padding: const EdgeInsets.all(16),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(children: [Text(year, style: TextStyle(fontSize: 12, color: p.primary, fontWeight: FontWeight.w700)), const Spacer(), Chip(label: Text(phase), visualDensity: VisualDensity.compact)]),
                  const SizedBox(height: 6),
                  Text(title, style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                  const SizedBox(height: 6),
                  Text(summary, style: TextStyle(fontSize: 13, color: p.textSecondary)),
                  const SizedBox(height: 8),
                  Text('العبرة: $lesson', style: TextStyle(fontSize: 12, color: p.accent, fontWeight: FontWeight.w600)),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
