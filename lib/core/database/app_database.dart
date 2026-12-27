import 'dart:io';
import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

part 'app_database.g.dart';

class Surahs extends Table {
  IntColumn get id => integer()();
  TextColumn get nameArabic => text()();
  TextColumn get revelationType => text()();
  IntColumn get ayahCount => integer()();

  @override
  Set<Column> get primaryKey => {id};
}

class Ayahs extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get surahId => integer().references(Surahs, #id)();
  IntColumn get ayahNumber => integer()();
  TextColumn get textUthmani => text()();
  TextColumn get textPlain => text()();
  IntColumn get pageNumber => integer()();
  IntColumn get juzNumber => integer()();
}

class QuranBookmarks extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get surahId => integer()();
  IntColumn get ayahNumber => integer()();
  TextColumn get label => text().withDefault(const Constant('إشارة مرجعية'))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();

  @override
  List<Set<Column>> get uniqueKeys => [
        {surahId, ayahNumber},
      ];
}

class QuranNotes extends Table {
  IntColumn get id => integer().autoIncrement()();
  IntColumn get surahId => integer()();
  IntColumn get ayahNumber => integer()();
  TextColumn get content => text()();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

class AdhkarItems extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get category => text()();
  TextColumn get arabicText => text()();
  TextColumn get reference => text()();
  TextColumn get virtue => text()();
  IntColumn get targetCount => integer().withDefault(const Constant(1))();
}

class TasbeehSessions extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get phrase => text()();
  IntColumn get count => integer().withDefault(const Constant(0))();
  DateTimeColumn get updatedAt => dateTime().withDefault(currentDateAndTime)();
}

class PrayerLogs extends Table {
  IntColumn get id => integer().autoIncrement()();
  DateTimeColumn get prayerDate => dateTime()();
  TextColumn get prayerKey => text()();
  TextColumn get status => text()();
  DateTimeColumn get loggedAt => dateTime().withDefault(currentDateAndTime)();

  @override
  List<Set<Column>> get uniqueKeys => [
        {prayerDate, prayerKey},
      ];
}

class KhatmahPlans extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  IntColumn get targetDays => integer()();
  IntColumn get currentPage => integer().withDefault(const Constant(1))();
  BoolColumn get isActive => boolean().withDefault(const Constant(true))();
  DateTimeColumn get startedAt => dateTime().withDefault(currentDateAndTime)();
}

class DuaJournalEntries extends Table {
  IntColumn get id => integer().autoIncrement()();
  TextColumn get title => text()();
  TextColumn get body => text()();
  TextColumn get entryType => text().withDefault(const Constant('dua'))();
  TextColumn get status => text().withDefault(const Constant('ongoing'))();
  DateTimeColumn get createdAt => dateTime().withDefault(currentDateAndTime)();
}

@DriftDatabase(tables: [
  Surahs,
  Ayahs,
  QuranBookmarks,
  QuranNotes,
  AdhkarItems,
  TasbeehSessions,
  PrayerLogs,
  KhatmahPlans,
  DuaJournalEntries,
])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;

  Stream<List<QuranBookmark>> watchBookmarks() =>
      (select(quranBookmarks)..orderBy([(t) => OrderingTerm.desc(t.createdAt)]))
          .watch();

  Future<void> toggleBookmark({
    required int surahId,
    required int ayahNumber,
    String label = 'إشارة مرجعية',
  }) async {
    final existing = await (select(quranBookmarks)
          ..where((t) =>
              t.surahId.equals(surahId) & t.ayahNumber.equals(ayahNumber)))
        .getSingleOrNull();

    if (existing != null) {
      await (delete(quranBookmarks)..where((t) => t.id.equals(existing.id)))
          .go();
    } else {
      await into(quranBookmarks).insert(
        QuranBookmarksCompanion.insert(
          surahId: surahId,
          ayahNumber: ayahNumber,
          label: Value(label),
        ),
      );
    }
  }

  Future<void> logPrayer({
    required DateTime day,
    required String prayerKey,
    required String status,
  }) {
    final normalized = DateTime(day.year, day.month, day.day);
    return into(prayerLogs).insertOnConflictUpdate(
      PrayerLogsCompanion.insert(
        prayerDate: normalized,
        prayerKey: prayerKey,
        status: status,
      ),
    );
  }

  Stream<List<PrayerLog>> watchPrayersForDay(DateTime day) {
    final normalized = DateTime(day.year, day.month, day.day);
    return (select(prayerLogs)..where((t) => t.prayerDate.equals(normalized)))
        .watch();
  }

  Stream<List<DuaJournalEntry>> watchJournal({String? type}) {
    final query = select(duaJournalEntries)
      ..orderBy([(t) => OrderingTerm.desc(t.createdAt)]);
    if (type != null) {
      query.where((t) => t.entryType.equals(type));
    }
    return query.watch();
  }

  Future<int> addJournalEntry({
    required String title,
    required String body,
    String entryType = 'dua',
  }) {
    return into(duaJournalEntries).insert(
      DuaJournalEntriesCompanion.insert(
        title: title,
        body: body,
        entryType: Value(entryType),
      ),
    );
  }

  Future<void> markDuaAnswered(int id, bool answered) {
    return (update(duaJournalEntries)..where((t) => t.id.equals(id))).write(
      DuaJournalEntriesCompanion(
        status: Value(answered ? 'answered' : 'ongoing'),
      ),
    );
  }
}

LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dir = await getApplicationDocumentsDirectory();
    final file = File(p.join(dir.path, 'sakeenah.sqlite'));
    return NativeDatabase.createInBackground(file);
  });
}
