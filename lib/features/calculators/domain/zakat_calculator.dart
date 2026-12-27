class ZakatResult {
  const ZakatResult({required this.nisab, required this.netWealth, required this.dueAmount});
  final double nisab;
  final double netWealth;
  final double dueAmount;
  bool get isDue => dueAmount > 0;
}

class ZakatCalculator {
  static ZakatResult calculate({
    required double goldPricePerGram24k,
    required double cash,
    required double goldGrams,
    required double stocksAndTrade,
    required double debts,
  }) {
    final nisab = goldPricePerGram24k * 85;
    final gross = cash + (goldGrams * goldPricePerGram24k) + stocksAndTrade;
    final net = (gross - debts).clamp(0, double.infinity).toDouble();
    final due = (nisab > 0 && net >= nisab) ? net * 0.025 : 0.0;
    return ZakatResult(nisab: nisab, netWealth: net, dueAmount: due);
  }
}
