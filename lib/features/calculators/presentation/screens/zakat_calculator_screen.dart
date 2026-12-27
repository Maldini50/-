import 'package:flutter/material.dart';
import '../../../../core/theme/sakeenah_palette.dart';
import '../../domain/zakat_calculator.dart';

class ZakatCalculatorScreen extends StatefulWidget {
  const ZakatCalculatorScreen({super.key});
  @override
  State<ZakatCalculatorScreen> createState() => _ZakatCalculatorScreenState();
}

class _ZakatCalculatorScreenState extends State<ZakatCalculatorScreen> {
  final _cashCtrl = TextEditingController();
  final _goldGramsCtrl = TextEditingController();
  final _goldPriceCtrl = TextEditingController(text: '3800');
  final _stocksCtrl = TextEditingController();
  final _debtCtrl = TextEditingController();

  double _num(TextEditingController c) => double.tryParse(c.text.replaceAll(',', '').trim()) ?? 0;

  @override
  void dispose() {
    _cashCtrl.dispose();
    _goldGramsCtrl.dispose();
    _goldPriceCtrl.dispose();
    _stocksCtrl.dispose();
    _debtCtrl.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.sakeenah;
    final result = ZakatCalculator.calculate(
      goldPricePerGram24k: _num(_goldPriceCtrl),
      cash: _num(_cashCtrl),
      goldGrams: _num(_goldGramsCtrl),
      stocksAndTrade: _num(_stocksCtrl),
      debts: _num(_debtCtrl),
    );

    return Scaffold(
      appBar: AppBar(title: const Text('حاسبة الزكاة الشاملة')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          Card(
            color: p.surfaceElevated,
            child: Padding(
              padding: const EdgeInsets.all(18),
              child: Column(
                children: [
                  Text(result.isDue ? 'مقدار الزكاة المستحقة (2.5%)' : 'لم يبلغ المال النصاب بعد', style: TextStyle(fontSize: 13, color: p.textSecondary)),
                  const SizedBox(height: 6),
                  Text(result.dueAmount.toStringAsFixed(2), style: TextStyle(fontSize: 34, fontWeight: FontWeight.w700, color: result.isDue ? p.primary : p.textPrimary)),
                  const SizedBox(height: 6),
                  Text('صافي الوعاء الزكوي: ${result.netWealth.toStringAsFixed(0)} • النصاب: ${result.nisab.toStringAsFixed(0)}', textAlign: TextAlign.center, style: TextStyle(fontSize: 11, color: p.textSecondary)),
                ],
              ),
            ),
          ),
          const SizedBox(height: 16),
          _field(_goldPriceCtrl, 'سعر جرام الذهب عيار 24 (بعملتك المحلية)'),
          _field(_cashCtrl, 'المدخرات النقدية والحسابات البنكية'),
          _field(_goldGramsCtrl, 'وزن الذهب المملوك للادخار (بالجرام)'),
          _field(_stocksCtrl, 'قيمة الأسهم أو عروض التجارة'),
          _field(_debtCtrl, 'الديون الحالة المستحقة عليك (تُخصم)'),
        ],
      ),
    );
  }

  Widget _field(TextEditingController c, String label) => Padding(
        padding: const EdgeInsets.only(bottom: 12),
        child: TextField(
          controller: c,
          keyboardType: const TextInputType.numberWithOptions(decimal: true),
          onChanged: (_) => setState(() {}),
          decoration: InputDecoration(labelText: label, border: OutlineInputBorder(borderRadius: BorderRadius.circular(14))),
        ),
      );
}
