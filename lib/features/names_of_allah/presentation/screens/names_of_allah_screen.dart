import 'package:flutter/material.dart';
import '../../../../core/theme/sakeenah_palette.dart';
import '../../../../core/theme/sakeenah_theme.dart';

class AllahNameItem {
  const AllahNameItem({required this.number, required this.name, required this.meaning, required this.reflection, required this.dua});
  final int number;
  final String name;
  final String meaning;
  final String reflection;
  final String dua;
}

const List<AllahNameItem> kNamesSeed = [
  AllahNameItem(number: 1, name: 'الرَّحْمَنُ', meaning: 'ذو الرحمة الواسعة التي شملت كل المخلوقات.', reflection: 'كل نفس تتنفسه هو أثر من رحمته.', dua: 'اللَّهُمَّ ارْحَمْنِي بِرَحْمَتِكَ الَّتِي وَسِعَتْ كُلَّ شَيْءٍ.'),
  AllahNameItem(number: 2, name: 'الرَّحِيمُ', meaning: 'الموصل لرحمته الخاصة بالمؤمنين لطفاً وهدايةً.', reflection: 'ما صرفه عنك رحمة كما أن ما أعطاك رحمة.', dua: 'يَا رَحِيمُ أَلْهِمْنِي الرِّضَا وَالسَّكِينَةَ.'),
  AllahNameItem(number: 3, name: 'السَّلَامُ', meaning: 'واهب الطمأنينة والأمان للقلوب.', reflection: 'لا يُطلب السلام الحقيقي للروح إلا من «السلام».', dua: 'اللَّهُمَّ أَنْتَ السَّلَامُ وَمِنْكَ السَّلَامُ.'),
  AllahNameItem(number: 4, name: 'اللَّطِيفُ', meaning: 'يسوق الخير لعباده من حيث لا يحتسبون.', reflection: 'أعظم الأقدار خيراً تبدأ خفية بلطف.', dua: 'اللَّهُمَّ الْطُفْ بِي فِي تَيْسِيرِ كُلِّ عَسِيرٍ.'),
  AllahNameItem(number: 5, name: 'الْوَدُودُ', meaning: 'المحب لعباده الصالحين والمحبوب في قلوبهم.', reflection: 'تودد إليه بطاعة خفية اليوم.', dua: 'اللَّهُمَّ ارْزُقْنِي حُبَّكَ وَحُبَّ مَنْ يُحِبُّكَ.'),
  AllahNameItem(number: 6, name: 'الْوَكِيلُ', meaning: 'الكافي لمن توكل عليه.', reflection: 'افعل ما تستطيع وفوّض ما لا تستطيع إليه.', dua: 'حَسْبُنَا اللَّهُ وَنِعْمَ الْوَكِيلُ.'),
  AllahNameItem(number: 7, name: 'الْفَتَّاحُ', meaning: 'يفتح أبواب الرزق والفرج عند انغلاق الأسباب.', reflection: 'الأبواب المغلقة تفتح بلحظة صدق مع الفتاح.', dua: 'اللَّهُمَّ افْتَحْ لِي أَبْوَابَ رَحْمَتِكَ.'),
  AllahNameItem(number: 8, name: 'الْجَبَّارُ', meaning: 'يجبر القلوب المنكسرة ويصلح شأن الضعفاء.', reflection: 'انكسارك قد يكون بداية جبر عظيم.', dua: 'اللَّهُمَّ اجْبُرْ كَسْرِي وَآوِنِي إِلَى رَحْمَتِكَ.'),
];

class NamesOfAllahScreen extends StatefulWidget {
  const NamesOfAllahScreen({super.key});
  @override
  State<NamesOfAllahScreen> createState() => _NamesOfAllahScreenState();
}

class _NamesOfAllahScreenState extends State<NamesOfAllahScreen> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final p = context.sakeenah;
    final filtered = kNamesSeed.where((i) => _query.trim().isEmpty || i.name.contains(_query) || i.meaning.contains(_query)).toList();
    return Scaffold(
      appBar: AppBar(title: const Text('أسماء الله الحسنى')),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(20, 8, 20, 12),
            child: TextField(onChanged: (v) => setState(() => _query = v), decoration: InputDecoration(hintText: 'ابحث عن اسم أو معنى...', prefixIcon: const Icon(Icons.search_rounded), filled: true, fillColor: p.surfaceElevated, border: OutlineInputBorder(borderRadius: BorderRadius.circular(16), borderSide: BorderSide.none))),
          ),
          Expanded(
            child: GridView.builder(
              padding: const EdgeInsets.fromLTRB(20, 0, 20, 24),
              gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(crossAxisCount: 2, mainAxisSpacing: 12, crossAxisSpacing: 12, childAspectRatio: 1.08),
              itemCount: filtered.length,
              itemBuilder: (context, index) {
                final item = filtered[index];
                return Card(
                  child: InkWell(
                    borderRadius: BorderRadius.circular(20),
                    onTap: () => showModalBottomSheet(
                      context: context,
                      builder: (_) => Padding(
                        padding: const EdgeInsets.fromLTRB(24, 24, 24, 34),
                        child: Column(mainAxisSize: MainAxisSize.min, children: [
                          Text(item.name, style: SakeenahTheme.quranTextStyle(fontSize: 34, color: p.primary, height: 1.3)),
                          const SizedBox(height: 12),
                          Text(item.meaning, textAlign: TextAlign.center, style: const TextStyle(fontWeight: FontWeight.w600)),
                          const SizedBox(height: 10),
                          Text('أثره: ${item.reflection}', textAlign: TextAlign.center, style: TextStyle(color: p.textSecondary)),
                          const SizedBox(height: 12),
                          Text(item.dua, textAlign: TextAlign.center, style: TextStyle(color: p.primary, fontWeight: FontWeight.w700)),
                        ]),
                      ),
                    ),
                    child: Padding(
                      padding: const EdgeInsets.all(14),
                      child: Column(mainAxisAlignment: MainAxisAlignment.center, children: [
                        Text('${item.number}', style: TextStyle(fontSize: 11, color: p.accent, fontWeight: FontWeight.w700)),
                        Text(item.name, style: SakeenahTheme.quranTextStyle(fontSize: 25, color: p.primary, height: 1.3)),
                        Text(item.meaning, maxLines: 2, overflow: TextOverflow.ellipsis, textAlign: TextAlign.center, style: TextStyle(fontSize: 11, color: p.textSecondary)),
                      ]),
                    ),
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
