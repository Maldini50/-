import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';
import 'package:intl/intl.dart';

import '../../../../core/theme/prayer_period.dart';
import '../../../../core/theme/sakeenah_palette.dart';
import '../../../../core/theme/sakeenah_theme.dart';
import '../../../../core/widgets/islamic_pattern_painter.dart';
import '../../../modules/presentation/controllers/modules_controller.dart';
import '../../../prayer_times/presentation/controllers/prayer_times_controller.dart';
import '../../domain/heart_state_model.dart';
import '../widgets/heart_state_sheet.dart';

class HomeScreen extends ConsumerWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = context.sakeenah;
    final prayerState = ref.watch(prayerTimesProvider);
    final enabledModules = ref.watch(modulesProvider);
    final timeFormat = DateFormat('hh:mm a', 'ar');

    final showInnovations = enabledModules.contains('innovations');
    final showAdhkar = enabledModules.contains('adhkar');

    return Scaffold(
      body: SafeArea(
        child: ListView(
          padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
          children: [
            Row(
              children: [
                Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(
                      'سكينة',
                      style: Theme.of(context).textTheme.headlineSmall?.copyWith(
                            fontWeight: FontWeight.w700,
                            color: p.primary,
                          ),
                    ),
                    Text(
                      prayerState.activePeriod.moodSubtitle,
                      style: TextStyle(fontSize: 12, color: p.textSecondary),
                    ),
                  ],
                ),
                const Spacer(),
                IconButton(
                  tooltip: 'تحديث الموقع',
                  onPressed: () => ref.read(prayerTimesProvider.notifier).refreshLocation(),
                  icon: Icon(Icons.my_location_rounded, color: p.primary),
                ),
              ],
            ),
            const SizedBox(height: 16),
            Container(
              decoration: BoxDecoration(
                borderRadius: BorderRadius.circular(24),
                gradient: LinearGradient(
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                  colors: [p.heroGradientStart, p.heroGradientEnd],
                ),
              ),
              clipBehavior: Clip.antiAlias,
              child: Stack(
                children: [
                  Positioned.fill(
                    child: CustomPaint(
                      painter: IslamicPatternPainter(color: Colors.white.withValues(alpha: 0.08)),
                    ),
                  ),
                  Padding(
                    padding: const EdgeInsets.all(22),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Row(
                          children: [
                            Container(
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 4),
                              decoration: BoxDecoration(
                                color: Colors.white.withValues(alpha: 0.16),
                                borderRadius: BorderRadius.circular(20),
                              ),
                              child: Text(
                                prayerState.activePeriod.label,
                                style: const TextStyle(color: Colors.white, fontSize: 12),
                              ),
                            ),
                            const Spacer(),
                            const Icon(Icons.location_on_outlined, size: 14, color: Colors.white70),
                            const SizedBox(width: 4),
                            Flexible(
                              child: Text(
                                prayerState.cityLabel,
                                overflow: TextOverflow.ellipsis,
                                style: const TextStyle(color: Colors.white70, fontSize: 11),
                              ),
                            ),
                          ],
                        ),
                        const SizedBox(height: 18),
                        Text(
                          'الصلاة القادمة: ${prayerState.nextPrayerName}',
                          style: const TextStyle(color: Colors.white70, fontSize: 14),
                        ),
                        const SizedBox(height: 4),
                        Text(
                          prayerState.formattedCountdown,
                          style: const TextStyle(
                            color: Colors.white,
                            fontSize: 38,
                            fontWeight: FontWeight.w700,
                            letterSpacing: 1.5,
                            fontFeatures: [FontFeature.tabularFigures()],
                          ),
                        ),
                        const SizedBox(height: 16),
                        SingleChildScrollView(
                          scrollDirection: Axis.horizontal,
                          child: Row(
                            children: prayerState.entries.map((entry) {
                              return Container(
                                margin: const EdgeInsets.only(left: 8),
                                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                                decoration: BoxDecoration(
                                  color: entry.isNext
                                      ? Colors.white.withValues(alpha: 0.24)
                                      : Colors.white.withValues(alpha: 0.08),
                                  borderRadius: BorderRadius.circular(14),
                                  border: entry.isNext
                                      ? Border.all(color: Colors.white.withValues(alpha: 0.6))
                                      : null,
                                ),
                                child: Column(
                                  children: [
                                    Text(entry.name, style: const TextStyle(color: Colors.white, fontSize: 11)),
                                    const SizedBox(height: 2),
                                    Text(
                                      timeFormat.format(entry.time),
                                      style: const TextStyle(color: Colors.white70, fontSize: 11, fontWeight: FontWeight.w600),
                                    ),
                                  ],
                                ),
                              );
                            }).toList(),
                          ),
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 14),
            SingleChildScrollView(
              scrollDirection: Axis.horizontal,
              child: Row(
                children: [
                  ChoiceChip(
                    label: const Text('تلقائي'),
                    selected: !prayerState.isPreviewOverride,
                    onSelected: (_) => ref.read(prayerTimesProvider.notifier).overridePeriod(null),
                  ),
                  const SizedBox(width: 6),
                  ...PrayerPeriod.values.map(
                    (period) => Padding(
                      padding: const EdgeInsets.only(left: 6),
                      child: ChoiceChip(
                        label: Text(period.label),
                        selected: prayerState.isPreviewOverride && prayerState.activePeriod == period,
                        onSelected: (_) => ref.read(prayerTimesProvider.notifier).overridePeriod(period),
                      ),
                    ),
                  ),
                ],
              ),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                Expanded(
                  child: _QuickActionCard(
                    icon: Icons.menu_book_rounded,
                    title: 'ورد الوقت',
                    subtitle: 'صفحة واحدة اليوم تكفي',
                    onTap: () => context.go('/quran'),
                  ),
                ),
                if (showAdhkar) ...[
                  const SizedBox(width: 12),
                  Expanded(
                    child: _QuickActionCard(
                      icon: Icons.spa_rounded,
                      title: 'الأذكار والمسبحة',
                      subtitle: 'ابدأ التسبيح بهدوء',
                      onTap: () => context.go('/adhkar'),
                    ),
                  ),
                ],
              ],
            ),
            if (showInnovations) ...[
              const SizedBox(height: 18),
              Card(
                child: Padding(
                  padding: const EdgeInsets.all(18),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text('كيف حال قلبك الآن؟', style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
                      const SizedBox(height: 4),
                      Text('اختر شعورك لتظهر لك آية وذكر ودعاء مناسب للحظتك', style: TextStyle(fontSize: 12, color: p.textSecondary)),
                      const SizedBox(height: 14),
                      Wrap(
                        spacing: 8,
                        runSpacing: 8,
                        children: kHeartStates.map((item) {
                          return ActionChip(
                            avatar: Icon(item.icon, size: 18, color: p.primary),
                            label: Text(item.label),
                            backgroundColor: p.surfaceElevated,
                            side: BorderSide(color: p.border),
                            onPressed: () {
                              showModalBottomSheet(
                                context: context,
                                isScrollControlled: true,
                                backgroundColor: Colors.transparent,
                                builder: (_) => HeartStateSheet(option: item),
                              );
                            },
                          );
                        }).toList(),
                      ),
                    ],
                  ),
                ),
              ),
            ],
            const SizedBox(height: 18),
            Card(
              child: Padding(
                padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 24),
                child: Column(
                  children: [
                    Text('آية للسكينة', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: p.accent)),
                    const SizedBox(height: 12),
                    Text(
                      '﴿وَهُوَ مَعَكُمْ أَيْنَ مَا كُنتُمْ ۚ وَاللَّهُ بِمَا تَعْمَلُونَ بَصِيرٌ﴾',
                      textAlign: TextAlign.center,
                      style: SakeenahTheme.quranTextStyle(fontSize: 23, color: p.textPrimary, height: 1.9),
                    ),
                    const SizedBox(height: 8),
                    Text('سورة الحديد • الآية 4', style: TextStyle(fontSize: 12, color: p.textSecondary)),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _QuickActionCard extends StatelessWidget {
  const _QuickActionCard({required this.icon, required this.title, required this.subtitle, required this.onTap});

  final IconData icon;
  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final p = context.sakeenah;
    return Card(
      child: InkWell(
        borderRadius: BorderRadius.circular(20),
        onTap: onTap,
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CircleAvatar(radius: 20, backgroundColor: p.primarySoft, foregroundColor: p.primary, child: Icon(icon, size: 22)),
              const SizedBox(height: 12),
              Text(title, style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14)),
              const SizedBox(height: 4),
              Text(subtitle, style: TextStyle(fontSize: 11, color: p.textSecondary)),
            ],
          ),
        ),
      ),
    );
  }
}
