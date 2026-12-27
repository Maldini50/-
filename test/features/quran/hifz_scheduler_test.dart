import 'package:flutter_test/flutter_test.dart';
import 'package:sakeenah/features/quran/domain/hifz_scheduler.dart';

void main() {
  group('HifzScheduler (SM-2)', () {
    HifzCard baseCard() => HifzCard(id: '1:1', surahName: 'الفاتحة', ayahNumber: 1, ayahText: 'بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ', nextReviewDate: DateTime(2026, 1, 1));

    test('يتبع تدرج SM-2 الصحيح عند التقييم الجيد المتتالي', () {
      var card = baseCard();
      card = HifzScheduler.review(card, HifzRecallQuality.good);
      expect(card.intervalDays, 1);
      card = HifzScheduler.review(card, HifzRecallQuality.good);
      expect(card.intervalDays, 6);
      card = HifzScheduler.review(card, HifzRecallQuality.good);
      expect(card.intervalDays, greaterThan(6));
    });

    test('يعيد التكرارات إلى الصفر عند طلب الإعادة', () {
      var card = baseCard().copyWith(repetitions: 4, intervalDays: 18);
      card = HifzScheduler.review(card, HifzRecallQuality.again);
      expect(card.repetitions, 0);
      expect(card.intervalDays, 1);
    });
  });
}
