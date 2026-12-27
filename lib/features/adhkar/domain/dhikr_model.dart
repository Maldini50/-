class DhikrItem {
  const DhikrItem({
    required this.id,
    required this.category,
    required this.text,
    required this.reference,
    required this.virtue,
    required this.target,
  });

  final String id;
  final String category;
  final String text;
  final String reference;
  final String virtue;
  final int target;
}
