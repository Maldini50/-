import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/theme/sakeenah_palette.dart';

class HajjUmrahGuideScreen extends StatefulWidget {
  const HajjUmrahGuideScreen({super.key});
  @override
  State<HajjUmrahGuideScreen> createState() => _HajjUmrahGuideScreenState();
}

class _HajjUmrahGuideScreenState extends State<HajjUmrahGuideScreen> {
  int _tawafLap = 0;
  int _saiLap = 0;
  int _mode = 0;

  static const _umrahSteps = [
    ('1. الإحرام من الميقات', 'الغسل والتطيب ثم نية العمرة وبدء التلبية.'),
    ('2. الطواف حول الكعبة (7 أشواط)', 'يبدأ وينتهي من الحجر الأسود مع الذكر والدعاء.'),
    ('3. ركعتا مقام إبراهيم وزمزم', 'صلاة ركعتين والشرب من ماء زمزم.'),
    ('4. السعي بين الصفا والمروة (7 أشواط)', 'الذهاب شوط والعودة شوط.'),
    ('5. الحلق أو التقصير', 'به تنتهي أعمال العمرة.'),
  ];

  void _increment(bool isTawaf) {
    final current = isTawaf ? _tawafLap : _saiLap;
    if (current >= 7) return;
    final next = current + 1;
    if (next == 7) { HapticFeedback.heavyImpact(); } else { HapticFeedback.mediumImpact(); }
    setState(() { if (isTawaf) { _tawafLap = next; } else { _saiLap = next; } });
  }

  @override
  Widget build(BuildContext context) {
    final p = context.sakeenah;
    return Scaffold(
      appBar: AppBar(title: const Text('دليل العمرة والحج')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: SegmentedButton<int>(
              segments: const [ButtonSegment(value: 0, label: Text('عداد الأشواط')), ButtonSegment(value: 1, label: Text('مناسك العمرة'))],
              selected: {_mode},
              onSelectionChanged: (s) => setState(() => _mode = s.first),
            ),
          ),
          Expanded(
            child: _mode == 0
                ? ListView(
                    padding: const EdgeInsets.all(20),
                    children: [
                      _lapCard(p, 'أشواط الطواف', _tawafLap, () => _increment(true), () => setState(() => _tawafLap = 0)),
                      const SizedBox(height: 16),
                      _lapCard(p, 'أشواط السعي', _saiLap, () => _increment(false), () => setState(() => _saiLap = 0)),
                    ],
                  )
                : ListView.builder(
                    padding: const EdgeInsets.all(20),
                    itemCount: _umrahSteps.length,
                    itemBuilder: (_, i) => Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      child: ListTile(leading: CircleAvatar(backgroundColor: p.primarySoft, foregroundColor: p.primary, child: Text('${i + 1}')), title: Text(_umrahSteps[i].$1, style: const TextStyle(fontWeight: FontWeight.w700)), subtitle: Text(_umrahSteps[i].$2)),
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _lapCard(SakeenahPalette p, String title, int current, VoidCallback onTap, VoidCallback onReset) => Card(
        child: InkWell(
          borderRadius: BorderRadius.circular(20),
          onTap: onTap,
          child: Padding(
            padding: const EdgeInsets.all(20),
            child: Column(
              children: [
                Row(children: [Expanded(child: Text(title, style: const TextStyle(fontSize: 17, fontWeight: FontWeight.w700))), IconButton(onPressed: onReset, icon: const Icon(Icons.refresh_rounded))]),
                const SizedBox(height: 10),
                Text(current >= 7 ? 'اكتمل ✓ (7 / 7)' : '$current / 7', style: TextStyle(fontSize: 34, fontWeight: FontWeight.w700, color: current >= 7 ? p.primary : p.textPrimary)),
                const SizedBox(height: 10),
                LinearProgressIndicator(value: current / 7, minHeight: 8, borderRadius: BorderRadius.circular(8), backgroundColor: p.surfaceElevated, color: p.primary),
              ],
            ),
          ),
        ),
      );
}
