import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/sakeenah_palette.dart';
import '../../../../core/theme/sakeenah_theme.dart';
import '../../data/quran_seed_data.dart';
import '../controllers/quran_controller.dart';

class QuranScreen extends ConsumerStatefulWidget {
  const QuranScreen({super.key, this.initialSurahId = 1});
  final int initialSurahId;

  @override
  ConsumerState<QuranScreen> createState() => _QuranScreenState();
}

class _QuranScreenState extends ConsumerState<QuranScreen> {
  late int _selectedSurahId;

  @override
  void initState() {
    super.initState();
    _selectedSurahId = widget.initialSurahId;
  }

  @override
  Widget build(BuildContext context) {
    final p = context.sakeenah;
    final readerState = ref.watch(quranReaderProvider);
    final notifier = ref.read(quranReaderProvider.notifier);
    final surah = kQuranSeed.firstWhere((s) => s.id == _selectedSurahId, orElse: () => kQuranSeed.first);

    return Scaffold(
      appBar: AppBar(
        title: Text(surah.name),
        actions: [
          IconButton(
            tooltip: 'إظهار/إخفاء التشكيل',
            onPressed: notifier.toggleDiacritics,
            icon: Icon(readerState.showDiacritics ? Icons.text_fields_rounded : Icons.title_rounded),
          ),
          IconButton(
            tooltip: 'تكبير وتصغير الخط',
            onPressed: () => _showFontSheet(context),
            icon: const Icon(Icons.format_size_rounded),
          ),
        ],
      ),
      body: Column(
        children: [
          SizedBox(
            height: 48,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              itemCount: kQuranSeed.length,
              separatorBuilder: (_, __) => const SizedBox(width: 8),
              itemBuilder: (context, index) {
                final item = kQuranSeed[index];
                return ChoiceChip(
                  label: Text(item.name),
                  selected: item.id == surah.id,
                  onSelected: (_) => setState(() => _selectedSurahId = item.id),
                );
              },
            ),
          ),
          const SizedBox(height: 10),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(20, 4, 20, 28),
              children: [
                Card(
                  child: Padding(
                    padding: const EdgeInsets.all(20),
                    child: Column(
                      children: [
                        Container(
                          width: double.infinity,
                          padding: const EdgeInsets.symmetric(vertical: 10),
                          decoration: BoxDecoration(
                            color: p.surfaceElevated,
                            borderRadius: BorderRadius.circular(14),
                            border: Border.all(color: p.border),
                          ),
                          child: Column(
                            children: [
                              Text(surah.name, style: TextStyle(fontWeight: FontWeight.w700, fontSize: 16, color: p.primary)),
                              Text('${surah.type} • ${surah.ayahs.length} آيات', style: TextStyle(fontSize: 11, color: p.textSecondary)),
                            ],
                          ),
                        ),
                        if (surah.showBismillah) ...[
                          const SizedBox(height: 16),
                          Text('بِسْمِ اللَّهِ الرَّحْمَٰنِ الرَّحِيمِ', style: SakeenahTheme.quranTextStyle(fontSize: readerState.fontSize, color: p.textPrimary)),
                        ],
                        const SizedBox(height: 12),
                        ...surah.ayahs.map((ayah) {
                          final marked = readerState.isBookmarked(surah.id, ayah.number);
                          final text = readerState.showDiacritics ? ayah.text : notifier.stripDiacritics(ayah.text);
                          return InkWell(
                            borderRadius: BorderRadius.circular(12),
                            onTap: () => notifier.toggleBookmark(surah.id, ayah.number),
                            child: Container(
                              width: double.infinity,
                              margin: const EdgeInsets.symmetric(vertical: 4),
                              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                              decoration: BoxDecoration(
                                color: marked ? p.primarySoft : Colors.transparent,
                                borderRadius: BorderRadius.circular(12),
                              ),
                              child: Row(
                                crossAxisAlignment: CrossAxisAlignment.start,
                                children: [
                                  Expanded(
                                    child: Text(
                                      '$text ﴿${ayah.number}﴾',
                                      textAlign: TextAlign.justify,
                                      style: SakeenahTheme.quranTextStyle(fontSize: readerState.fontSize, color: p.textPrimary),
                                    ),
                                  ),
                                  if (marked)
                                    Padding(
                                      padding: const EdgeInsets.only(right: 6, top: 8),
                                      child: Icon(Icons.bookmark_rounded, size: 18, color: p.primary),
                                    ),
                                ],
                              ),
                            ),
                          );
                        }),
                        const SizedBox(height: 12),
                        Text(
                          'اضغط على أي آية لإضافة أو إزالة إشارة مرجعية (${readerState.bookmarks.length} محفوظة)',
                          style: TextStyle(fontSize: 11, color: p.textSecondary),
                        ),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  void _showFontSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      builder: (_) => Consumer(
        builder: (context, ref, _) {
          final size = ref.watch(quranReaderProvider).fontSize;
          return Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                Text('حجم الخط العثماني: ${size.round()}', style: const TextStyle(fontWeight: FontWeight.w700)),
                Slider(value: size, min: 18, max: 42, divisions: 12, onChanged: (v) => ref.read(quranReaderProvider.notifier).setFontSize(v)),
              ],
            ),
          );
        },
      ),
    );
  }
}
