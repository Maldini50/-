import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:go_router/go_router.dart';

import '../../../../core/constants/app_modules.dart';
import '../../../../core/theme/sakeenah_palette.dart';
import '../controllers/modules_controller.dart';

class ModulesScreen extends ConsumerWidget {
  const ModulesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final p = context.sakeenah;
    final enabled = ref.watch(modulesProvider);
    final notifier = ref.read(modulesProvider.notifier);

    final totalFeatures = kAllSakeenahModules
        .fold<int>(0, (sum, item) => sum + item.featureCount);
    final activeFeatures = kAllSakeenahModules
        .where((item) => enabled.contains(item.id))
        .fold<int>(0, (sum, item) => sum + item.featureCount);

    return Scaffold(
      appBar: AppBar(title: const Text('استكشف الوحدات')),
      body: ListView(
        padding: const EdgeInsets.fromLTRB(20, 8, 20, 28),
        children: [
          Container(
            padding: const EdgeInsets.all(18),
            decoration: BoxDecoration(
              color: p.surfaceElevated,
              borderRadius: BorderRadius.circular(20),
              border: Border.all(color: p.border),
            ),
            child: Row(
              children: [
                CircleAvatar(
                  backgroundColor: p.primarySoft,
                  foregroundColor: p.primary,
                  child: const Icon(Icons.layers_rounded),
                ),
                const SizedBox(width: 12),
                Expanded(
                  child: Text(
                    'مفعّل الآن: $activeFeatures من أصل $totalFeatures+ ميزة فرعية في 8 وحدات مستقلة.',
                    style: const TextStyle(fontSize: 13, fontWeight: FontWeight.w600),
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 14),
          ...kAllSakeenahModules.map((module) {
            final isOn = enabled.contains(module.id);
            return Card(
              margin: const EdgeInsets.only(bottom: 12),
              child: ExpansionTile(
                shape: const Border(),
                leading: CircleAvatar(
                  backgroundColor: isOn ? p.primarySoft : p.surfaceElevated,
                  foregroundColor: isOn ? p.primary : p.textSecondary,
                  child: Icon(module.icon),
                ),
                title: Text(
                  module.title,
                  style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 14),
                ),
                subtitle: Text(
                  '${module.featureCount}+ ميزة • ${module.subtitle}',
                  style: TextStyle(fontSize: 11, color: p.textSecondary),
                ),
                trailing: Switch(
                  value: isOn,
                  onChanged: module.isCore ? null : (_) => notifier.toggle(module.id),
                ),
                children: [
                  Padding(
                    padding: const EdgeInsets.fromLTRB(16, 0, 16, 14),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        ...module.highlights.map(
                          (point) => Padding(
                            padding: const EdgeInsets.only(bottom: 6),
                            child: Row(
                              children: [
                                Icon(Icons.check_circle_outline_rounded, size: 16, color: p.primary),
                                const SizedBox(width: 8),
                                Expanded(child: Text(point, style: const TextStyle(fontSize: 12))),
                              ],
                            ),
                          ),
                        ),
                        if (module.links.isNotEmpty) ...[
                          const SizedBox(height: 10),
                          Wrap(
                            spacing: 8,
                            runSpacing: 8,
                            children: module.links
                                .map(
                                  (link) => ActionChip(
                                    label: Text(link.label),
                                    backgroundColor: p.primarySoft,
                                    onPressed: () => context.push(link.route),
                                  ),
                                )
                                .toList(),
                          ),
                        ],
                      ],
                    ),
                  ),
                ],
              ),
            );
          }),
        ],
      ),
    );
  }
}
