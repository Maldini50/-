import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/constants/app_modules.dart';
import '../../../../core/providers/core_providers.dart';

class ModulesNotifier extends Notifier<Set<String>> {
  static const _kEnabledModules = 'enabled_modules';

  @override
  Set<String> build() {
    final prefs = ref.watch(sharedPreferencesProvider);
    final saved = prefs.getStringList(_kEnabledModules);
    if (saved == null) {
      return kAllSakeenahModules.map((m) => m.id).toSet();
    }
    return saved.toSet();
  }

  Future<void> toggle(String moduleId) async {
    final item = kAllSakeenahModules.firstWhere((m) => m.id == moduleId);
    if (item.isCore) return;

    final next = Set<String>.from(state);
    if (!next.remove(moduleId)) {
      next.add(moduleId);
    }
    state = next;
    await ref.read(sharedPreferencesProvider).setStringList(_kEnabledModules, next.toList());
  }
}

final modulesProvider = NotifierProvider<ModulesNotifier, Set<String>>(
  ModulesNotifier.new,
);
