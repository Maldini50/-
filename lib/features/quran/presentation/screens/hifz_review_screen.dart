import 'package:flutter/material.dart';
import '../../../../core/theme/sakeenah_palette.dart';
import '../../../../core/theme/sakeenah_theme.dart';
import '../../domain/hifz_scheduler.dart';

class HifzReviewScreen extends StatefulWidget {
  const HifzReviewScreen({super.key});

  @override
  State<HifzReviewScreen> createState() => _HifzReviewScreenState();
}

class _HifzReviewScreenState extends State<HifzReviewScreen> {
  final List<HifzCard> _cards = [
    HifzCard(id: '1:5', surahName: 'سورة الفاتحة', ayahNumber: 5, ayahText: 'إِيَّاكَ نَعْبُدُ وَإِيَّاكَ نَسْتَعِينُ', nextReviewDate: DateTime.now()),
    HifzCard(id: '1:6', surahName: 'سورة الفاتحة', ayahNumber: 6, ayahText: 'اهْدِنَا الصِّرَاطَ الْمُسْتَقِيمَ', nextReviewDate: DateTime.now()),
    HifzCard(id: '112:3', surahName: 'سورة الإخلاص', ayahNumber: 3, ayahText: 'لَمْ يَلِدْ وَلَمْ يُولَدْ وَلَمْ يَكُن لَّهُ كُفُوًا أَحَدٌ', nextReviewDate: DateTime.now()),
  ];

  int _index = 0;
  bool _revealed = false;
  double _maskRatio = 0.5;

  void _rate(HifzRecallQuality quality) {
    final prevIndex = _index;
    setState(() {
      _cards[prevIndex] = HifzScheduler.review(_cards[prevIndex], quality);
      _revealed = false;
      _index = (_index + 1) % _cards.length;
    });
    ScaffoldMessenger.of(context).showSnackBar(
      SnackBar(content: Text('تمت جدولة المراجعة القادمة بعد ${_cards[prevIndex].intervalDays} يوم.')),
    );
  }

  @override
  Widget build(BuildContext context) {
    final p = context.sakeenah;
    final card = _cards[_index];
    final displayedText = _revealed ? card.ayahText : HifzScheduler.maskWords(card.ayahText, ratio: _maskRatio);

    return Scaffold(
      appBar: AppBar(title: const Text('مراجعة الحفظ الذكية')),
      body: Padding(
        padding: const EdgeInsets.all(20),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Row(
              children: [
                Text('نسبة الإخفاء: ${(_maskRatio * 100).round()}%', style: TextStyle(fontSize: 12, color: p.textSecondary)),
                Expanded(child: Slider(value: _maskRatio, min: 0.2, max: 0.8, divisions: 3, onChanged: (v) => setState(() => _maskRatio = v))),
              ],
            ),
            const SizedBox(height: 12),
            Expanded(
              child: Card(
                child: Padding(
                  padding: const EdgeInsets.all(24),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text('${card.surahName} • آية ${card.ayahNumber}', style: TextStyle(fontSize: 13, fontWeight: FontWeight.w700, color: p.primary)),
                      const SizedBox(height: 24),
                      Text(displayedText, textAlign: TextAlign.center, style: SakeenahTheme.quranTextStyle(fontSize: 28, color: p.textPrimary, height: 2.0)),
                      const SizedBox(height: 28),
                      Text('عدد التكرارات المتقنة: ${card.repetitions}', style: TextStyle(fontSize: 12, color: p.textSecondary)),
                    ],
                  ),
                ),
              ),
            ),
            const SizedBox(height: 16),
            if (!_revealed)
              FilledButton.icon(onPressed: () => setState(() => _revealed = true), icon: const Icon(Icons.visibility_rounded), label: const Text('إظهار الآية كاملة'))
            else
              Wrap(
                spacing: 8,
                runSpacing: 8,
                alignment: WrapAlignment.center,
                children: HifzRecallQuality.values.map((q) => OutlinedButton(onPressed: () => _rate(q), child: Text(q.label))).toList(),
              ),
          ],
        ),
      ),
    );
  }
}
