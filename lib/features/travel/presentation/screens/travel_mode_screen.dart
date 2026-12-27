import 'package:adhan/adhan.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:intl/intl.dart';
import '../../../../core/theme/sakeenah_palette.dart';
import '../../../prayer_times/presentation/controllers/prayer_times_controller.dart';

class TravelModeScreen extends ConsumerStatefulWidget {
  const TravelModeScreen({super.key});
  @override
  ConsumerState<TravelModeScreen> createState() => _TravelModeScreenState();
}

class _TravelModeScreenState extends ConsumerState<TravelModeScreen> {
  bool _isTraveling = false;
  HighLatitudeRule _rule = HighLatitudeRule.middle_of_the_night;

  @override
  Widget build(BuildContext context) {
    final p = context.sakeenah;
    final state = ref.watch(prayerTimesProvider);
    final fmt = DateFormat('hh:mm a', 'ar');
    final params = CalculationMethod.egyptian.getParameters()..highLatitudeRule = _rule;
    final pt = PrayerTimes.today(state.coordinates, params);
    final rows = [
      ('الفجر', 'ركعتان', fmt.format(pt.fajr)),
      ('الظهر', _isTraveling ? 'ركعتان (قصر)' : '4 ركعات', fmt.format(pt.dhuhr)),
      ('العصر', _isTraveling ? 'ركعتان (قصر)' : '4 ركعات', fmt.format(pt.asr)),
      ('المغرب', '3 ركعات', fmt.format(pt.maghrib)),
      ('العشاء', _isTraveling ? 'ركعتان (قصر)' : '4 ركعات', fmt.format(pt.isha)),
    ];

    return Scaffold(
      appBar: AppBar(title: const Text('وضع السفر والطائرة')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Card(child: SwitchListTile(title: const Text('تفعيل رخصة السفر الآن', style: TextStyle(fontWeight: FontWeight.w700)), value: _isTraveling, onChanged: (v) => setState(() => _isTraveling = v))),
          const SizedBox(height: 10),
          ...rows.map((r) => Card(margin: const EdgeInsets.only(bottom: 8), child: ListTile(title: Text(r.$1), subtitle: Text(r.$2, style: TextStyle(color: _isTraveling && r.$2.contains('قصر') ? p.primary : p.textSecondary)), trailing: Text(r.$3)))),
          const SizedBox(height: 12),
          DropdownButtonFormField<HighLatitudeRule>(
            value: _rule,
            decoration: const InputDecoration(labelText: 'قاعدة خطوط العرض العليا', border: OutlineInputBorder()),
            items: const [
              DropdownMenuItem(value: HighLatitudeRule.middle_of_the_night, child: Text('منتصف الليل')),
              DropdownMenuItem(value: HighLatitudeRule.seventh_of_the_night, child: Text('سُبع الليل')),
              DropdownMenuItem(value: HighLatitudeRule.twilight_angle, child: Text('زاوية الشفق')),
            ],
            onChanged: (v) { if (v != null) setState(() => _rule = v); },
          ),
        ],
      ),
    );
  }
}
