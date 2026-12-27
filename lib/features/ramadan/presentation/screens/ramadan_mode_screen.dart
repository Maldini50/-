import 'package:adhan/adhan.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/sakeenah_palette.dart';
import '../../../prayer_times/presentation/controllers/prayer_times_controller.dart';

class RamadanModeScreen extends ConsumerStatefulWidget {
  const RamadanModeScreen({super.key});
  @override
  ConsumerState<RamadanModeScreen> createState() => _RamadanModeScreenState();
}

class _RamadanModeScreenState extends ConsumerState<RamadanModeScreen> {
  final Set<String> _checked = {};
  static const _habits = ['صلاة التراويح', 'ركعتا التهجد', 'بركة السحور', 'دعاء عند الإفطار', 'صدقة اليوم'];

  @override
  Widget build(BuildContext context) {
    final p = context.sakeenah;
    final state = ref.watch(prayerTimesProvider);
    final now = DateTime.now();
    final timeFormat = DateFormat('hh:mm a', 'ar');
    final params = CalculationMethod.egyptian.getParameters()..madhab = Madhab.shafi;
    final tomorrow = PrayerTimes(state.coordinates, DateComponents.from(now.add(const Duration(days: 1))), params);
    final isFastingNow = now.isAfter(state.prayerTimes.fajr) && now.isBefore(state.prayerTimes.maghrib);
    final targetTime = isFastingNow ? state.prayerTimes.maghrib : (now.isBefore(state.prayerTimes.fajr) ? state.prayerTimes.fajr : tomorrow.fajr);
    final rem = targetTime.difference(now);

    return Scaffold(
      appBar: AppBar(title: const Text('وضع رمضان الشامل')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Container(
            padding: const EdgeInsets.all(22),
            decoration: BoxDecoration(borderRadius: BorderRadius.circular(24), gradient: LinearGradient(colors: [p.heroGradientStart, p.heroGradientEnd])),
            child: Column(
              children: [
                Text(isFastingNow ? 'المتبقي على الإفطار' : 'المتبقي على الفجر / الإمساك', style: const TextStyle(color: Colors.white70)),
                const SizedBox(height: 6),
                Text('${rem.inHours.clamp(0, 23).toString().padLeft(2, '0')}:${(rem.inMinutes % 60).clamp(0, 59).toString().padLeft(2, '0')}:${(rem.inSeconds % 60).clamp(0, 59).toString().padLeft(2, '0')}', style: const TextStyle(color: Colors.white, fontSize: 38, fontWeight: FontWeight.w700)),
                const SizedBox(height: 10),
                Text('الفجر ${timeFormat.format(state.prayerTimes.fajr)}  •  المغرب ${timeFormat.format(state.prayerTimes.maghrib)}', style: const TextStyle(color: Colors.white70, fontSize: 12)),
              ],
            ),
          ),
          const SizedBox(height: 16),
          Card(
            child: Column(
              children: _habits.map((h) => CheckboxListTile(
                value: _checked.contains(h),
                title: Text(h),
                onChanged: (_) => setState(() { if (!_checked.add(h)) _checked.remove(h); }),
              )).toList(),
            ),
          ),
        ],
      ),
    );
  }
}
