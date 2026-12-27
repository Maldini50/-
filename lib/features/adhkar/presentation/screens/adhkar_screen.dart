import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/sakeenah_palette.dart';
import '../../../../core/theme/sakeenah_theme.dart';
import '../../data/adhkar_seed_data.dart';
import '../controllers/adhkar_controller.dart';

class AdhkarScreen extends ConsumerStatefulWidget {
  const AdhkarScreen({super.key});

  @override
  ConsumerState<AdhkarScreen> createState() => _AdhkarScreenState();
}

class _AdhkarScreenState extends ConsumerState<AdhkarScreen> {
  int _tab = 0;
  String _category = 'morning';

  @override
  Widget build(BuildContext context) {
    final state = ref.watch(adhkarProvider);
    final notifier = ref.read(adhkarProvider.notifier);

    if (state.blindMode && _tab == 1) {
      return GestureDetector(
        onTap: notifier.incrementTasbeeh,
        behavior: HitTestBehavior.opaque,
        child: Scaffold(
          backgroundColor: Colors.black,
          body: SafeArea(
            child: Column(
              children: [
                Align(
                  alignment: Alignment.topLeft,
                  child: IconButton(
                    icon: const Icon(Icons.close, color: Colors.white54),
                    onPressed: notifier.toggleBlindMode,
                  ),
                ),
                const Spacer(),
                Text(state.currentPhrase, style: const TextStyle(color: Colors.white54, fontSize: 22)),
                const SizedBox(height: 16),
                Text('${state.tasbeehCount}', style: const TextStyle(color: Colors.white70, fontSize: 72, fontWeight: FontWeight.w300)),
                const SizedBox(height: 12),
                const Text('اضغط في أي مكان للتسبيح', style: TextStyle(color: Colors.white38, fontSize: 13)),
                const Spacer(),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      appBar: AppBar(title: const Text('الأذكار والمسبحة')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: SegmentedButton<int>(
              segments: const [
                ButtonSegment(value: 0, label: Text('حصن المسلم')),
                ButtonSegment(value: 1, label: Text('المسبحة الذكية')),
              ],
              selected: {_tab},
              onSelectionChanged: (set) => setState(() => _tab = set.first),
            ),
          ),
          Expanded(child: _tab == 0 ? _buildAdhkarList(context) : _buildTasbeeh(context)),
        ],
      ),
    );
  }

  Widget _buildAdhkarList(BuildContext context) {
    final p = context.sakeenah;
    final state = ref.watch(adhkarProvider);
    final notifier = ref.read(adhkarProvider.notifier);
    final items = kAdhkarSeed.where((e) => e.category == _category).toList();

    return ListView(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 24),
      children: [
        Row(
          children: [
            _categoryChip('morning', 'الصباح'),
            const SizedBox(width: 8),
            _categoryChip('evening', 'المساء'),
            const SizedBox(width: 8),
            _categoryChip('sleep', 'النوم'),
            const Spacer(),
            TextButton.icon(
              onPressed: () => notifier.resetCategory(_category),
              icon: const Icon(Icons.refresh_rounded, size: 18),
              label: const Text('تصفير'),
            ),
          ],
        ),
        const SizedBox(height: 10),
        ...items.map((item) {
          final current = state.adhkarProgress[item.id] ?? 0;
          final done = current >= item.target;
          return Card(
            margin: const EdgeInsets.only(bottom: 12),
            child: InkWell(
              borderRadius: BorderRadius.circular(20),
              onTap: () => notifier.incrementDhikr(item.id, item.target),
              child: Padding(
                padding: const EdgeInsets.all(18),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    Text(item.text, style: SakeenahTheme.quranTextStyle(fontSize: 21, color: p.textPrimary, height: 1.9)),
                    const SizedBox(height: 10),
                    Text('${item.reference} • ${item.virtue}', style: TextStyle(fontSize: 12, color: p.textSecondary)),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        Expanded(
                          child: LinearProgressIndicator(
                            value: (current / item.target).clamp(0, 1),
                            backgroundColor: p.surfaceElevated,
                            color: p.primary,
                            borderRadius: BorderRadius.circular(8),
                            minHeight: 6,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Container(
                          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                          decoration: BoxDecoration(
                            color: done ? p.primary : p.primarySoft,
                            borderRadius: BorderRadius.circular(14),
                          ),
                          child: Text(
                            done ? 'تم ✓' : '$current / ${item.target}',
                            style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700, color: done ? Colors.white : p.primary),
                          ),
                        ),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          );
        }),
      ],
    );
  }

  Widget _categoryChip(String id, String label) => ChoiceChip(
        label: Text(label),
        selected: _category == id,
        onSelected: (_) => setState(() => _category = id),
      );

  Widget _buildTasbeeh(BuildContext context) {
    final p = context.sakeenah;
    final state = ref.watch(adhkarProvider);
    final notifier = ref.read(adhkarProvider.notifier);
    final ringProgress = (state.tasbeehCount % state.tasbeehTarget) / state.tasbeehTarget;

    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 8, 20, 20),
      child: Column(
        children: [
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(kTasbeehPhrases.length, (index) {
                return Padding(
                  padding: const EdgeInsets.only(left: 8),
                  child: ChoiceChip(
                    label: Text(kTasbeehPhrases[index]),
                    selected: state.selectedPhraseIndex == index,
                    onSelected: (_) => notifier.selectPhrase(index),
                  ),
                );
              }),
            ),
          ),
          const SizedBox(height: 8),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              const Text('الهدف: '),
              for (final target in [33, 99, 100])
                Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: ChoiceChip(
                    label: Text('$target'),
                    selected: state.tasbeehTarget == target,
                    onSelected: (_) => notifier.setTarget(target),
                  ),
                ),
            ],
          ),
          const Spacer(),
          GestureDetector(
            onTap: notifier.incrementTasbeeh,
            child: SizedBox(
              width: 230,
              height: 230,
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox.expand(
                    child: CircularProgressIndicator(
                      value: state.tasbeehCount == 0 ? 0 : (ringProgress == 0 ? 1 : ringProgress),
                      strokeWidth: 10,
                      backgroundColor: p.surfaceElevated,
                      color: p.primary,
                      strokeCap: StrokeCap.round,
                    ),
                  ),
                  Container(
                    width: 192,
                    height: 192,
                    decoration: BoxDecoration(shape: BoxShape.circle, color: p.surface, border: Border.all(color: p.border)),
                    child: Column(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        Text('${state.tasbeehCount}', style: TextStyle(fontSize: 54, fontWeight: FontWeight.w700, color: p.primary)),
                        Text('الإجمالي: ${state.tasbeehTotal}', style: TextStyle(fontSize: 12, color: p.textSecondary)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          Text(state.currentPhrase, style: SakeenahTheme.quranTextStyle(fontSize: 22, color: p.textPrimary, height: 1.4)),
          const Spacer(),
          Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              OutlinedButton.icon(onPressed: notifier.resetTasbeeh, icon: const Icon(Icons.refresh_rounded), label: const Text('تصفير الدورة')),
              const SizedBox(width: 12),
              FilledButton.tonalIcon(onPressed: notifier.toggleBlindMode, icon: const Icon(Icons.visibility_off_outlined), label: const Text('العد بدون نظر')),
            ],
          ),
        ],
      ),
    );
  }
}
