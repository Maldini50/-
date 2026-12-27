import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../core/theme/sakeenah_theme.dart';
import '../features/prayer_times/presentation/controllers/prayer_times_controller.dart';
import 'router/app_router.dart';

class SakeenahApp extends ConsumerWidget {
  const SakeenahApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final router = ref.watch(appRouterProvider);
    final activePeriod = ref.watch(
      prayerTimesProvider.select((s) => s.activePeriod),
    );

    return MaterialApp.router(
      title: 'سكينة',
      debugShowCheckedModeBanner: false,
      locale: const Locale('ar'),
      supportedLocales: const [Locale('ar')],
      localizationsDelegates: const [
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      theme: SakeenahTheme.buildForPeriod(activePeriod),
      themeAnimationDuration: const Duration(milliseconds: 650),
      themeAnimationCurve: Curves.easeInOut,
      routerConfig: router,
      builder: (context, child) {
        return Directionality(
          textDirection: TextDirection.rtl,
          child: child ?? const SizedBox.shrink(),
        );
      },
    );
  }
}
