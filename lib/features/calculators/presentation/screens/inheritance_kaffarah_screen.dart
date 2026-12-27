import 'package:flutter/material.dart';
import '../../../../core/theme/sakeenah_palette.dart';

class InheritanceKaffarahScreen extends StatefulWidget {
  const InheritanceKaffarahScreen({super.key});
  @override
  State<InheritanceKaffarahScreen> createState() => _InheritanceKaffarahScreenState();
}

class _InheritanceKaffarahScreenState extends State<InheritanceKaffarahScreen> {
  int _tab = 0;
  final _estateCtrl = TextEditingController(text: '100000');
  bool _hasSpouse = false;
  bool _isDeceasedMale = true;
  bool _hasFather = false;
  bool _hasMother = false;
  int _sons = 1;
  int _daughters = 1;
  final _mealCostCtrl = TextEditingController(text: '50');
  int _missedDays = 1;

  double _val(TextEditingController c) => double.tryParse(c.text.replaceAll(',', '').trim()) ?? 0;

  @override
  void dispose() {
    _estateCtrl.dispose();
    _mealCostCtrl.dispose();
    super.dispose();
  }

  Map<String, double> _calculateSimpleShares() {
    final estate = _val(_estateCtrl);
    if (estate <= 0) return {};
    final hasChildren = (_sons + _daughters) > 0;
    final shares = <String, double>{};
    double used = 0;
    if (_hasSpouse) {
      final frac = _isDeceasedMale ? (hasChildren ? 1 / 8 : 1 / 4) : (hasChildren ? 1 / 4 : 1 / 2);
      shares[_isDeceasedMale ? 'الزوجة' : 'الزوج'] = estate * frac;
      used += estate * frac;
    }
    if (_hasMother) {
      final frac = hasChildren ? 1 / 6 : 1 / 3;
      shares['الأم'] = estate * frac;
      used += estate * frac;
    }
    if (_hasFather && hasChildren) {
      shares['الأب (الفرض)'] = estate * (1 / 6);
      used += estate * (1 / 6);
    }
    final remainder = (estate - used).clamp(0, estate).toDouble();
    if (hasChildren && remainder > 0) {
      final parts = (_sons * 2) + _daughters;
      if (_sons > 0) shares['الذكور ($_sons)'] = remainder * ((_sons * 2) / parts);
      if (_daughters > 0) shares['الإناث ($_daughters)'] = remainder * (_daughters / parts);
    } else if (_hasFather && remainder > 0) {
      shares['الأب (تعصيباً)'] = remainder;
    }
    return shares;
  }

  @override
  Widget build(BuildContext context) {
    final p = context.sakeenah;
    return Scaffold(
      appBar: AppBar(title: const Text('المواريث والكفارات')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: SegmentedButton<int>(
              segments: const [ButtonSegment(value: 0, label: Text('المواريث (تقديري)')), ButtonSegment(value: 1, label: Text('الكفارات والفدية'))],
              selected: {_tab},
              onSelectionChanged: (s) => setState(() => _tab = s.first),
            ),
          ),
          Expanded(child: _tab == 0 ? _buildInheritance(p) : _buildKaffarah(p)),
        ],
      ),
    );
  }

  Widget _buildInheritance(SakeenahPalette p) {
    final shares = _calculateSimpleShares();
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        TextField(controller: _estateCtrl, keyboardType: const TextInputType.numberWithOptions(decimal: true), onChanged: (_) => setState(() {}), decoration: const InputDecoration(labelText: 'صافي التركة', border: OutlineInputBorder())),
        SwitchListTile(title: const Text('يوجد زوج / زوجة'), value: _hasSpouse, onChanged: (v) => setState(() => _hasSpouse = v)),
        if (_hasSpouse)
          Row(children: [
            ChoiceChip(label: const Text('المتوفى رجل'), selected: _isDeceasedMale, onSelected: (_) => setState(() => _isDeceasedMale = true)),
            const SizedBox(width: 8),
            ChoiceChip(label: const Text('المتوفاة امرأة'), selected: !_isDeceasedMale, onSelected: (_) => setState(() => _isDeceasedMale = false)),
          ]),
        SwitchListTile(title: const Text('الأب على قيد الحياة'), value: _hasFather, onChanged: (v) => setState(() => _hasFather = v)),
        SwitchListTile(title: const Text('الأم على قيد الحياة'), value: _hasMother, onChanged: (v) => setState(() => _hasMother = v)),
        Row(children: [
          Expanded(child: _counter('الأبناء الذكور', _sons, (v) => setState(() => _sons = v))),
          const SizedBox(width: 12),
          Expanded(child: _counter('البنات', _daughters, (v) => setState(() => _daughters = v))),
        ]),
        const SizedBox(height: 12),
        Card(
          color: p.surfaceElevated,
          child: Padding(
            padding: const EdgeInsets.all(16),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: shares.entries.map((e) => Padding(padding: const EdgeInsets.symmetric(vertical: 4), child: Row(children: [Expanded(child: Text(e.key)), Text(e.value.toStringAsFixed(2), style: TextStyle(fontWeight: FontWeight.w700, color: p.primary))]))).toList(),
            ),
          ),
        ),
        const SizedBox(height: 8),
        Text('تنبيه: هذه الحاسبة للحالات المبسطة فقط؛ يُرجى مراجعة دار الإفتاء للحالات المركبة.', style: TextStyle(fontSize: 11, color: p.textSecondary)),
      ],
    );
  }

  Widget _buildKaffarah(SakeenahPalette p) {
    final meal = _val(_mealCostCtrl);
    return ListView(
      padding: const EdgeInsets.all(20),
      children: [
        TextField(controller: _mealCostCtrl, keyboardType: const TextInputType.numberWithOptions(decimal: true), onChanged: (_) => setState(() {}), decoration: const InputDecoration(labelText: 'متوسط تكلفة إطعام مسكين واحد', border: OutlineInputBorder())),
        const SizedBox(height: 14),
        Card(child: ListTile(title: const Text('كفارة اليمين (10 مساكين)'), trailing: Text((meal * 10).toStringAsFixed(0), style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: p.primary)))),
        const SizedBox(height: 10),
        _counter('أيام فدية الصيام', _missedDays, (v) => setState(() => _missedDays = v)),
        Card(color: p.surfaceElevated, child: ListTile(title: Text('إجمالي الفدية ($_missedDays يوم)'), trailing: Text((meal * _missedDays).toStringAsFixed(0), style: TextStyle(fontSize: 20, fontWeight: FontWeight.w700, color: p.primary)))),
      ],
    );
  }

  Widget _counter(String label, int val, ValueChanged<int> onChanged) => Card(
        child: Padding(
          padding: const EdgeInsets.all(8),
          child: Column(
            children: [
              Text(label, style: const TextStyle(fontSize: 12)),
              Row(mainAxisAlignment: MainAxisAlignment.center, children: [
                IconButton(onPressed: val > 0 ? () => onChanged(val - 1) : null, icon: const Icon(Icons.remove_circle_outline)),
                Text('$val', style: const TextStyle(fontWeight: FontWeight.w700)),
                IconButton(onPressed: () => onChanged(val + 1), icon: const Icon(Icons.add_circle_outline)),
              ]),
            ],
          ),
        ),
      );
}
