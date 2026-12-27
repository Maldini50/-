import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../core/providers/core_providers.dart';
import '../../features/accessibility/presentation/screens/senior_mode_screen.dart';
import '../../features/adhkar/presentation/screens/adhkar_screen.dart';
import '../../features/audio/presentation/screens/audio_player_screen.dart';
import '../../features/calculators/presentation/screens/inheritance_kaffarah_screen.dart';
import '../../features/calculators/presentation/screens/zakat_calculator_screen.dart';
import '../../features/family/presentation/screens/family_habits_screen.dart';
import '../../features/hadith/presentation/screens/hadith_library_screen.dart';
import '../../features/hajj_umrah/presentation/screens/hajj_umrah_guide_screen.dart';
import '../../features/home/presentation/screens/home_screen.dart';
import '../../features/journal/presentation/screens/dua_journal_screen.dart';
import '../../features/kids/presentation/screens/kids_mode_screen.dart';
import '../../features/modules/presentation/screens/modules_screen.dart';
import '../../features/names_of_allah/presentation/screens/names_of_allah_screen.dart';
import '../../features/notifications/presentation/screens/adhan_settings_screen.dart';
import '../../features/qibla/presentation/screens/qibla_screen.dart';
import '../../features/quran/presentation/screens/ayah_card_generator_screen.dart';
import '../../features/quran/presentation/screens/hifz_review_screen.dart';
import '../../features/quran/presentation/screens/quran_screen.dart';
import '../../features/ramadan/presentation/screens/ramadan_mode_screen.dart';
import '../../features/seerah/presentation/screens/seerah_timeline_screen.dart';
import '../../features/travel/presentation/screens/travel_mode_screen.dart';
import '../shell/main_shell.dart';

final appRouterProvider = Provider<GoRouter>((ref) {
  return GoRouter(
    initialLocation: '/',
    routes: [
      StatefulShellRoute.indexedStack(
        builder: (context, state, navigationShell) {
          return MainShell(navigationShell: navigationShell);
        },
        branches: [
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/',
                name: 'home',
                builder: (context, state) => const HomeScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/quran',
                name: 'quran',
                builder: (context, state) => const QuranScreen(),
                routes: [
                  GoRoute(
                    path: ':surahId',
                    name: 'surah',
                    builder: (context, state) {
                      final surahId =
                          int.tryParse(state.pathParameters['surahId'] ?? '1') ?? 1;
                      return QuranScreen(initialSurahId: surahId);
                    },
                  ),
                ],
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/adhkar',
                name: 'adhkar',
                builder: (context, state) => const AdhkarScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/qibla',
                name: 'qibla',
                builder: (context, state) => const QiblaScreen(),
              ),
            ],
          ),
          StatefulShellBranch(
            routes: [
              GoRoute(
                path: '/modules',
                name: 'modules',
                builder: (context, state) => const ModulesScreen(),
              ),
            ],
          ),
        ],
      ),
      GoRoute(path: '/hifz', builder: (_, __) => const HifzReviewScreen()),
      GoRoute(path: '/ayah-card', builder: (_, __) => const AyahCardGeneratorScreen()),
      GoRoute(path: '/audio', builder: (_, __) => const AudioPlayerScreen()),
      GoRoute(path: '/adhan-settings', builder: (_, __) => const AdhanSettingsScreen()),
      GoRoute(
        path: '/journal',
        builder: (_, __) => DuaJournalScreen(database: ref.read(appDatabaseProvider)),
      ),
      GoRoute(path: '/zakat', builder: (_, __) => const ZakatCalculatorScreen()),
      GoRoute(path: '/inheritance', builder: (_, __) => const InheritanceKaffarahScreen()),
      GoRoute(path: '/ramadan', builder: (_, __) => const RamadanModeScreen()),
      GoRoute(path: '/senior', builder: (_, __) => const SeniorModeScreen()),
      GoRoute(path: '/names', builder: (_, __) => const NamesOfAllahScreen()),
      GoRoute(path: '/hajj-umrah', builder: (_, __) => const HajjUmrahGuideScreen()),
      GoRoute(path: '/hadith', builder: (_, __) => const HadithLibraryScreen()),
      GoRoute(path: '/seerah', builder: (_, __) => const SeerahTimelineScreen()),
      GoRoute(path: '/kids', builder: (_, __) => const KidsModeScreen()),
      GoRoute(path: '/family', builder: (_, __) => const FamilyHabitsScreen()),
      GoRoute(path: '/travel', builder: (_, __) => const TravelModeScreen()),
    ],
  );
});
