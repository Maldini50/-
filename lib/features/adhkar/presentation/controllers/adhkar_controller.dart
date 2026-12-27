import 'package:flutter/services.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/core_providers.dart';
import '../../data/adhkar_seed_data.dart';

class AdhkarState {
  const AdhkarState({
    required this.tasbeehCount,
    required this.tasbeehTotal,
    required this.tasbeehTarget,
    required this.selectedPhraseIndex,
    required this.blindMode,
    required this.adhkarProgress,
  });

  final int tasbeehCount;
  final int tasbeehTotal;
  final int tasbeehTarget;
  final int selectedPhraseIndex;
  final bool blindMode;
  final Map<String, int> adhkarProgress;

  String get currentPhrase => kTasbeehPhrases[selectedPhraseIndex];

  AdhkarState copyWith({
    int? tasbeehCount,
    int? tasbeehTotal,
    int? tasbeehTarget,
    int? selectedPhraseIndex,
    bool? blindMode,
    Map<String, int>? adhkarProgress,
  }) {
    return AdhkarState(
      tasbeehCount: tasbeehCount ?? this.tasbeehCount,
      tasbeehTotal: tasbeehTotal ?? this.tasbeehTotal,
      tasbeehTarget: tasbeehTarget ?? this.tasbeehTarget,
      selectedPhraseIndex: selectedPhraseIndex ?? this.selectedPhraseIndex,
      blindMode: blindMode ?? this.blindMode,
      adhkarProgress: adhkarProgress ?? this.adhkarProgress,
    );
  }
}

class AdhkarNotifier extends Notifier<AdhkarState> {
  static const _kCount = 'tasbeeh_count';
  static const _kTotal = 'tasbeeh_total';
  static const _kTarget = 'tasbeeh_target';
  static const _kPhrase = 'tasbeeh_phrase';

  @override
  AdhkarState build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    final progress = <String, int>{};
    for (final item in kAdhkarSeed) {
      progress[item.id] = prefs.getInt('dhikr_${item.id}') ?? 0;
    }
    return AdhkarState(
      tasbeehCount: prefs.getInt(_kCount) ?? 0,
      tasbeehTotal: prefs.getInt(_kTotal) ?? 0,
      tasbeehTarget: prefs.getInt(_kTarget) ?? 33,
      selectedPhraseIndex: prefs.getInt(_kPhrase) ?? 0,
      blindMode: false,
      adhkarProgress: progress,
    );
  }

  Future<void> incrementTasbeeh() async {
    final nextCount = state.tasbeehCount + 1;
    final nextTotal = state.tasbeehTotal + 1;
    if (nextCount % state.tasbeehTarget == 0) {
      HapticFeedback.heavyImpact();
    } else {
      HapticFeedback.lightImpact();
    }
    state = state.copyWith(tasbeehCount: nextCount, tasbeehTotal: nextTotal);
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.setInt(_kCount, nextCount);
    await prefs.setInt(_kTotal, nextTotal);
  }

  Future<void> resetTasbeeh() async {
    HapticFeedback.mediumImpact();
    state = state.copyWith(tasbeehCount: 0);
    await ref.read(sharedPreferencesProvider).setInt(_kCount, 0);
  }

  Future<void> selectPhrase(int index) async {
    state = state.copyWith(selectedPhraseIndex: index, tasbeehCount: 0);
    final prefs = ref.read(sharedPreferencesProvider);
    await prefs.setInt(_kPhrase, index);
    await prefs.setInt(_kCount, 0);
  }

  Future<void> setTarget(int target) async {
    state = state.copyWith(tasbeehTarget: target);
    await ref.read(sharedPreferencesProvider).setInt(_kTarget, target);
  }

  void toggleBlindMode() => state = state.copyWith(blindMode: !state.blindMode);

  Future<void> incrementDhikr(String id, int target) async {
    final current = state.adhkarProgress[id] ?? 0;
    if (current >= target) return;
    final next = current + 1;
    if (next == target) {
      HapticFeedback.mediumImpact();
    } else {
      HapticFeedback.selectionClick();
    }
    final updated = Map<String, int>.from(state.adhkarProgress)..[id] = next;
    state = state.copyWith(adhkarProgress: updated);
    await ref.read(sharedPreferencesProvider).setInt('dhikr_$id', next);
  }

  Future<void> resetCategory(String category) async {
    final updated = Map<String, int>.from(state.adhkarProgress);
    final prefs = ref.read(sharedPreferencesProvider);
    for (final item in kAdhkarSeed.where((e) => e.category == category)) {
      updated[item.id] = 0;
      await prefs.setInt('dhikr_${item.id}', 0);
    }
    state = state.copyWith(adhkarProgress: updated);
  }
}

final adhkarProvider = NotifierProvider<AdhkarNotifier, AdhkarState>(
  AdhkarNotifier.new,
);
