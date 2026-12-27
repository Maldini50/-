import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/providers/core_providers.dart';
import '../../../../core/theme/sakeenah_palette.dart';
import '../../../prayer_times/presentation/controllers/prayer_times_controller.dart';
import '../../data/adhan_scheduler_service.dart';
import '../../domain/prayer_notification_config.dart';

class AdhanSettingsScreen extends ConsumerStatefulWidget {
  const AdhanSettingsScreen({super.key});

  @override
  ConsumerState<AdhanSettingsScreen> createState() => _AdhanSettingsScreenState();
}

class _AdhanSettingsScreenState extends ConsumerState<AdhanSettingsScreen> {
  final AdhanSchedulerService _scheduler = AdhanSchedulerService();
  late List<PrayerNotificationConfig> _configs;
  bool _saving = false;
  static const _prayers = [('fajr', 'الفجر'), ('dhuhr', 'الظهر'), ('asr', 'العصر'), ('maghrib', 'المغرب'), ('isha', 'العشاء')];

  @override
  void initState() {
    super.initState();
    final prefs = ref.read(sharedPreferencesProvider);
    _configs = _prayers.map((entry) {
      final (key, name) = entry;
      final modeIndex = prefs.getInt('notif_mode_$key') ?? 0;
      return PrayerNotificationConfig(
        prayerKey: key,
        prayerName: name,
        mode: NotificationSoundMode.values[modeIndex.clamp(0, NotificationSoundMode.values.length - 1)],
        enablePreReminder: prefs.getBool('notif_pre_enabled_$key') ?? false,
        preReminderMinutes: prefs.getInt('notif_pre_mins_$key') ?? 10,
      );
    }).toList();
  }

  Future<void> _saveAndReschedule() async {
    setState(() => _saving = true);
    final prefs = ref.read(sharedPreferencesProvider);
    final coords = ref.read(prayerTimesProvider).coordinates;
    for (final cfg in _configs) {
      await prefs.setInt('notif_mode_${cfg.prayerKey}', cfg.mode.index);
      await prefs.setBool('notif_pre_enabled_${cfg.prayerKey}', cfg.enablePreReminder);
      await prefs.setInt('notif_pre_mins_${cfg.prayerKey}', cfg.preReminderMinutes);
    }
    await _scheduler.initialize();
    await _scheduler.requestPermissions();
    await _scheduler.scheduleNextDays(coordinates: coords, prefs: prefs);
    await _scheduler.registerBackgroundRefresh();
    if (!mounted) return;
    setState(() => _saving = false);
    ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تم حفظ تفضيلات الأذان وإعادة الجدولة للأيام القادمة.')));
  }

  @override
  Widget build(BuildContext context) {
    final p = context.sakeenah;
    return Scaffold(
      appBar: AppBar(title: const Text('تخصيص الأذان والتنبيهات')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 32),
        children: [
          ...List.generate(_configs.length, (i) {
            final cfg = _configs[i];
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: Padding(
                padding: const EdgeInsets.all(16),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Text('صلاة ${cfg.prayerName}', style: const TextStyle(fontSize: 16, fontWeight: FontWeight.w700)),
                        const Spacer(),
                        DropdownButton<NotificationSoundMode>(
                          value: cfg.mode,
                          underline: const SizedBox.shrink(),
                          items: NotificationSoundMode.values.map((m) => DropdownMenuItem(value: m, child: Text(m.label))).toList(),
                          onChanged: (mode) { if (mode != null) setState(() => _configs[i] = cfg.copyWith(mode: mode)); },
                        ),
                      ],
                    ),
                    const Divider(),
                    SwitchListTile(
                      contentPadding: EdgeInsets.zero,
                      title: const Text('تنبيه قبل الأذان'),
                      subtitle: Text('قبل الأذان بـ ${cfg.preReminderMinutes} دقائق', style: TextStyle(fontSize: 12, color: p.textSecondary)),
                      value: cfg.enablePreReminder,
                      onChanged: (v) => setState(() => _configs[i] = cfg.copyWith(enablePreReminder: v)),
                    ),
                    if (cfg.enablePreReminder)
                      Slider(value: cfg.preReminderMinutes.toDouble(), min: 5, max: 30, divisions: 5, label: '${cfg.preReminderMinutes} د', onChanged: (v) => setState(() => _configs[i] = cfg.copyWith(preReminderMinutes: v.round()))),
                  ],
                ),
              ),
            );
          }),
          const SizedBox(height: 8),
          FilledButton.icon(
            onPressed: _saving ? null : _saveAndReschedule,
            icon: _saving ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)) : const Icon(Icons.notifications_active_rounded),
            label: const Text('حفظ وإعادة جدولة الأذان في الخلفية'),
          ),
        ],
      ),
    );
  }
}
