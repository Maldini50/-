import 'package:flutter_test/flutter_test.dart';
import 'package:sakeenah/features/calculators/domain/zakat_calculator.dart';

void main() {
  test('لا تجب الزكاة تحت النصاب', () {
    final r = ZakatCalculator.calculate(goldPricePerGram24k: 4000, cash: 100000, goldGrams: 0, stocksAndTrade: 0, debts: 0);
    expect(r.isDue, isFalse);
  });

  test('تحسب 2.5% بدقة بعد خصم الديون', () {
    final r = ZakatCalculator.calculate(goldPricePerGram24k: 4000, cash: 500000, goldGrams: 0, stocksAndTrade: 0, debts: 100000);
    expect(r.dueAmount, closeTo(10000, 0.01));
  });
}
