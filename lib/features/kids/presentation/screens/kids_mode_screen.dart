import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import '../../../../core/theme/sakeenah_palette.dart';

class KidsModeScreen extends StatefulWidget {
  const KidsModeScreen({super.key});
  @override
  State<KidsModeScreen> createState() => _KidsModeScreenState();
}

class _KidsModeScreenState extends State<KidsModeScreen> {
  final Set<int> _done = {};
  int _stars = 0;
  static const _wudu = ['أقول: بسم الله', 'أغسل كفي ثلاث مرات', 'أتمضمض وأستنشق', 'أغسل وجهي ثلاث مرات', 'أغسل يديّ إلى المرفقين', 'أمسح رأسي وأذنيّ', 'أغسل رجليّ إلى الكعبين'];

  @override
  Widget build(BuildContext context) {
    final p = context.sakeenah;
    return Scaffold(
      appBar: AppBar(title: const Text('براعم الإيمان'), actions: [Padding(padding: const EdgeInsets.only(left: 16), child: Chip(avatar: const Icon(Icons.star_rounded, color: Colors.amber), label: Text('$_stars')))]),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Card(color: p.primarySoft, child: Padding(padding: const EdgeInsets.all(16), child: Text('تعلّم خطوات الوضوء واجمع نجوم الخير اليوم!', style: TextStyle(fontWeight: FontWeight.w700, color: p.primary)))),
          const SizedBox(height: 12),
          Card(
            child: Column(
              children: List.generate(_wudu.length, (i) => CheckboxListTile(
                value: _done.contains(i),
                title: Text('${i + 1}. ${_wudu[i]}'),
                onChanged: (_) {
                  HapticFeedback.selectionClick();
                  setState(() {
                    if (_done.contains(i)) { _done.remove(i); } else { _done.add(i); _stars += 1; }
                  });
                },
              )),
            ),
          ),
        ],
      ),
    );
  }
}
