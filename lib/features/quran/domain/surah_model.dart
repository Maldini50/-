class AyahItem {
  const AyahItem({required this.number, required this.text});
  final int number;
  final String text;
}

class SurahItem {
  const SurahItem({
    required this.id,
    required this.name,
    required this.type,
    required this.ayahs,
    this.showBismillah = true,
  });
  final int id;
  final String name;
  final String type;
  final List<AyahItem> ayahs;
  final bool showBismillah;
}
