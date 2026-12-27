enum HifzRecallQuality {
  again(1, 'أحتاج إعادة'),
  hard(3, 'بصعوبة'),
  good(4, 'جيد'),
  easy(5, 'متقن');

  const HifzRecallQuality(this.score, this.label);
  final int score;
  final String label;
}

class HifzCard {
  const HifzCard({
    required this.id,
    required this.surahName,
    required this.ayahNumber,
    required this.ayahText,
    this.repetitions = 0,
    this.intervalDays = 1,
    this.easeFactor = 2.5,
    required this.nextReviewDate,
  });

  final String id;
  final String surahName;
  final int ayahNumber;
  final String ayahText;
  final int repetitions;
  final int intervalDays;
  final double easeFactor;
  final DateTime nextReviewDate;

  HifzCard copyWith({int? repetitions, int? intervalDays, double? easeFactor, DateTime? nextReviewDate}) {
    return HifzCard(
      id: id,
      surahName: surahName,
      ayahNumber: ayahNumber,
      ayahText: ayahText,
      repetitions: repetitions ?? this.repetitions,
      intervalDays: intervalDays ?? this.intervalDays,
      easeFactor: easeFactor ?? this.easeFactor,
      nextReviewDate: nextReviewDate ?? this.nextReviewDate,
    );
  }
}

class HifzScheduler {
  static HifzCard review(HifzCard card, HifzRecallQuality quality) {
    final q = quality.score;
    var reps = card.repetitions;
    var interval = card.intervalDays;
    var ef = card.easeFactor;

    if (q < 3) {
      reps = 0;
      interval = 1;
    } else {
      if (reps == 0) {
        interval = 1;
      } else if (reps == 1) {
        interval = 6;
      } else {
        interval = (interval * ef).round();
      }
      reps += 1;
    }

    ef = ef + (0.1 - (5 - q) * (0.08 + (5 - q) * 0.02));
    if (ef < 1.3) ef = 1.3;

    return card.copyWith(
      repetitions: reps,
      intervalDays: interval,
      easeFactor: ef,
      nextReviewDate: DateTime.now().add(Duration(days: interval)),
    );
  }

  static String maskWords(String text, {double ratio = 0.4}) {
    final words = text.split(' ');
    if (words.length <= 2) return text;
    final buffer = <String>[];
    for (int i = 0; i < words.length; i++) {
      final shouldHide = i > 0 && ((i * 37) % 100) < (ratio * 100);
      buffer.add(shouldHide ? '______' : words[i]);
    }
    return buffer.join(' ');
  }
}
