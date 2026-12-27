import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';
import '../../../prayer_times/presentation/controllers/prayer_times_controller.dart';

class SeniorModeScreen extends ConsumerWidget {
  const SeniorModeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final prayerState = ref.watch(prayerTimesProvider);
    final timeFormat = DateFormat('hh:mm a', 'ar');
    return Theme(
      data: ThemeData(
        brightness: Brightness.dark,
        scaffoldBackgroundColor: Colors.black,
        useMaterial3: true,
        colorScheme: const ColorScheme.dark(primary: Color(0xFFFFD54F), onPrimary: Colors.black, surface: Color(0xFF141414), onSurface: Colors.white),
      ),
      child: Scaffold(
        appBar: AppBar(backgroundColor: Colors.black, title: const Text('الوضع المبسط', style: TextStyle(fontSize: 24, fontWeight: FontWeight.bold))),
        body: ListView(
          padding: const EdgeInsets.all(20),
          children: [
            Container(
              padding: const EdgeInsets.all(24),
              decoration: BoxDecoration(color: const Color(0xFF1A1A1A), borderRadius: BorderRadius.circular(24), border: Border.all(color: const Color(0xFFFFD54F), width: 2)),
              child: Column(children: [
                Text('الصلاة القادمة: ${prayerState.nextPrayerName}', style: const TextStyle(fontSize: 24, color: Colors.white, fontWeight: FontWeight.bold)),
                Text(timeFormat.format(prayerState.nextPrayerTime), style: const TextStyle(fontSize: 42, color: Color(0xFFFFD54F), fontWeight: FontWeight.bold)),
              ]),
            ),
            const SizedBox(height: 18),
            _bigBtn(Icons.menu_book_rounded, 'قراءة القرآن الكريم', () => context.go('/quran')),
            const SizedBox(height: 12),
            _bigBtn(Icons.spa_rounded, 'الأذكار والتسبيح', () => context.go('/adhkar')),
            const SizedBox(height: 12),
            _bigBtn(Icons.explore_rounded, 'اتجاه القبلة', () => context.go('/qibla')),
            const SizedBox(height: 12),
            _bigBtn(Icons.volume_up_rounded, 'تلاوات صوتية هادئة', () => context.push('/audio')),
          ],
        ),
      ),
    );
  }

  Widget _bigBtn(IconData icon, String label, VoidCallback onTap) => SizedBox(
        height: 80,
        child: FilledButton.icon(
          style: FilledButton.styleFrom(shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)), alignment: Alignment.centerRight, padding: const EdgeInsets.symmetric(horizontal: 24)),
          onPressed: onTap,
          icon: Icon(icon, size: 32),
          label: Text(label, style: const TextStyle(fontSize: 22, fontWeight: FontWeight.bold)),
        ),
      );
}
