import 'package:flutter/material.dart';
import '../../../../core/theme/sakeenah_palette.dart';

class FamilyHabitsScreen extends StatefulWidget {
  const FamilyHabitsScreen({super.key});
  @override
  State<FamilyHabitsScreen> createState() => _FamilyHabitsScreenState();
}

class _FamilyHabitsScreenState extends State<FamilyHabitsScreen> {
  final Set<int> _done = {};
  static const _habits = ['شرب الماء جلوساً مع التسمية', 'الابتسامة في وجه الأهل', 'إفشاء السلام عند دخول البيت', 'قراءة سورة الملك قبل النوم', 'دعاء الخروج والدخول'];

  @override
  Widget build(BuildContext context) {
    final p = context.sakeenah;
    final growth = _done.length / _habits.length;
    return Scaffold(
      appBar: AppBar(title: const Text('العائلة وشجرة العادات')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Card(
            color: p.surfaceElevated,
            child: Padding(
              padding: const EdgeInsets.all(20),
              child: Column(children: [
                Icon(Icons.park_rounded, size: 46 + (growth * 24), color: p.primary),
                const SizedBox(height: 8),
                Text('نمو شجرة اليوم: ${_done.length} من ${_habits.length}', style: const TextStyle(fontWeight: FontWeight.w700)),
                const SizedBox(height: 10),
                LinearProgressIndicator(value: growth, minHeight: 8, borderRadius: BorderRadius.circular(8)),
              ]),
            ),
          ),
          const SizedBox(height: 14),
          Card(
            child: Column(
              children: List.generate(_habits.length, (i) => CheckboxListTile(
                value: _done.contains(i),
                title: Text(_habits[i]),
                onChanged: (_) => setState(() { if (!_done.add(i)) _done.remove(i); }),
              )),
            ),
          ),
        ],
      ),
    );
  }
}
