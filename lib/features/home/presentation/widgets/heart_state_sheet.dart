import 'package:flutter/material.dart';
import '../../../../core/theme/sakeenah_palette.dart';
import '../../../../core/theme/sakeenah_theme.dart';
import '../../domain/heart_state_model.dart';

class HeartStateSheet extends StatelessWidget {
  const HeartStateSheet({super.key, required this.option});

  final HeartStateOption option;

  @override
  Widget build(BuildContext context) {
    final p = context.sakeenah;
    return Container(
      decoration: BoxDecoration(
        color: p.surface,
        borderRadius: const BorderRadius.vertical(top: Radius.circular(28)),
      ),
      padding: const EdgeInsets.fromLTRB(24, 14, 24, 32),
      child: SingleChildScrollView(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Center(
              child: Container(
                width: 40,
                height: 4,
                decoration: BoxDecoration(
                  color: p.border,
                  borderRadius: BorderRadius.circular(2),
                ),
              ),
            ),
            const SizedBox(height: 18),
            Row(
              children: [
                CircleAvatar(
                  backgroundColor: p.primarySoft,
                  foregroundColor: p.primary,
                  child: Icon(option.icon),
                ),
                const SizedBox(width: 12),
                Text(
                  'حين تشعر بأن قلبك ${option.label}',
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700),
                ),
              ],
            ),
            const SizedBox(height: 18),
            Container(
              padding: const EdgeInsets.all(18),
              decoration: BoxDecoration(
                color: p.surfaceElevated,
                borderRadius: BorderRadius.circular(20),
              ),
              child: Column(
                children: [
                  Text(
                    option.ayah,
                    textAlign: TextAlign.center,
                    style: SakeenahTheme.quranTextStyle(fontSize: 22, color: p.textPrimary, height: 1.9),
                  ),
                  const SizedBox(height: 8),
                  Text(option.ayahSource, style: TextStyle(fontSize: 12, color: p.textSecondary)),
                ],
              ),
            ),
            const SizedBox(height: 14),
            _InfoTile(title: 'ذكر الوقت', body: option.dhikr, icon: Icons.spa_rounded),
            const SizedBox(height: 10),
            _InfoTile(title: 'دعاء لك', body: option.dua, icon: Icons.volunteer_activism_rounded),
            const SizedBox(height: 10),
            _InfoTile(title: 'نصيحة نبوية هادئة', body: option.propheticAdvice, icon: Icons.lightbulb_outline_rounded),
          ],
        ),
      ),
    );
  }
}

class _InfoTile extends StatelessWidget {
  const _InfoTile({required this.title, required this.body, required this.icon});

  final String title;
  final String body;
  final IconData icon;

  @override
  Widget build(BuildContext context) {
    final p = context.sakeenah;
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: p.border),
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Icon(icon, size: 20, color: p.primary),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(title, style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: p.primary)),
                const SizedBox(height: 4),
                Text(body, style: TextStyle(fontSize: 14, height: 1.55, color: p.textPrimary)),
              ],
            ),
          ),
        ],
      ),
    );
  }
}
