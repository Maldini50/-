import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/core_providers.dart';

class QuranReaderState {
  const QuranReaderState({
    required this.fontSize,
    required this.showDiacritics,
    required this.bookmarks,
  });

  final double fontSize;
  final bool showDiacritics;
  final Set<String> bookmarks;

  bool isBookmarked(int surahId, int ayahNumber) => bookmarks.contains('$surahId:$ayahNumber');

  QuranReaderState copyWith({double? fontSize, bool? showDiacritics, Set<String>? bookmarks}) {
    return QuranReaderState(
      fontSize: fontSize ?? this.fontSize,
      showDiacritics: showDiacritics ?? this.showDiacritics,
      bookmarks: bookmarks ?? this.bookmarks,
    );
  }
}

class QuranReaderNotifier extends Notifier<QuranReaderState> {
  static const _kFontSize = 'quran_font_size';
  static const _kBookmarks = 'quran_bookmarks';

  @override
  QuranReaderState build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    return QuranReaderState(
      fontSize: prefs.getDouble(_kFontSize) ?? 26,
      showDiacritics: true,
      bookmarks: (prefs.getStringList(_kBookmarks) ?? []).toSet(),
    );
  }

  Future<void> setFontSize(double size) async {
    final clamped = size.clamp(18.0, 42.0);
    state = state.copyWith(fontSize: clamped);
    await ref.read(sharedPreferencesProvider).setDouble(_kFontSize, clamped);
  }

  void toggleDiacritics() => state = state.copyWith(showDiacritics: !state.showDiacritics);

  Future<void> toggleBookmark(int surahId, int ayahNumber) async {
    final key = '$surahId:$ayahNumber';
    final next = Set<String>.from(state.bookmarks);
    if (!next.remove(key)) next.add(key);
    state = state.copyWith(bookmarks: next);
    await ref.read(sharedPreferencesProvider).setStringList(_kBookmarks, next.toList());
  }

  String stripDiacritics(String input) {
    final reg = RegExp(r'[\u0610-\u061A\u064B-\u065F\u0670\u06D6-\u06ED]');
    return input.replaceAll(reg, '');
  }
}

final quranReaderProvider = NotifierProvider<QuranReaderNotifier, QuranReaderState>(
  QuranReaderNotifier.new,
);
