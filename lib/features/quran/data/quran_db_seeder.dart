import 'dart:convert';
import 'package:drift/drift.dart';
import 'package:flutter/services.dart';
import '../../../core/database/app_database.dart';

class QuranDbSeeder {
  QuranDbSeeder(this._db);
  final AppDatabase _db;

  Future<void> seedIfNeeded() async {
    final existingCount = await _db.surahs.count().getSingle();
    if (existingCount >= 114) return;
    final rawJson = await rootBundle.loadString('assets/data/quran_hafs.json');
    final List<dynamic> surahList = jsonDecode(rawJson) as List<dynamic>;

    await _db.batch((batch) {
      for (final dynamic rawSurah in surahList) {
        final s = rawSurah as Map<String, dynamic>;
        final surahId = s['id'] as int;
        final ayahs = (s['ayahs'] as List<dynamic>).cast<Map<String, dynamic>>();
        batch.insert(
          _db.surahs,
          SurahsCompanion.insert(
            id: Value(surahId),
            nameArabic: s['name'] as String,
            revelationType: s['type'] as String,
            ayahCount: ayahs.length,
          ),
          mode: InsertMode.insertOrReplace,
        );
        for (final a in ayahs) {
          final uthmani = a['text'] as String;
          batch.insert(
            _db.ayahs,
            AyahsCompanion.insert(
              surahId: surahId,
              ayahNumber: a['n'] as int,
              textUthmani: uthmani,
              textPlain: _stripTashkeel(uthmani),
              pageNumber: a['page'] as int,
              juzNumber: a['juz'] as int,
            ),
          );
        }
      }
    });
  }

  String _stripTashkeel(String input) {
    final reg = RegExp(r'[\u0610-\u061A\u064B-\u065F\u0670\u06D6-\u06ED]');
    return input.replaceAll(reg, '');
  }
}
