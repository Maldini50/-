import 'package:flutter/material.dart';
import '../../../../core/database/app_database.dart';
import '../../../../core/theme/sakeenah_palette.dart';

class DuaJournalScreen extends StatefulWidget {
  const DuaJournalScreen({super.key, required this.database});
  final AppDatabase database;

  @override
  State<DuaJournalScreen> createState() => _DuaJournalScreenState();
}

class _DuaJournalScreenState extends State<DuaJournalScreen> {
  String _filterType = 'dua';

  @override
  Widget build(BuildContext context) {
    final p = context.sakeenah;
    return Scaffold(
      appBar: AppBar(title: const Text('دفتر النعم والأدعية')),
      floatingActionButton: FloatingActionButton.extended(
        onPressed: _showAddSheet,
        icon: const Icon(Icons.add_rounded),
        label: Text(_filterType == 'dua' ? 'دعاء جديد' : 'نعمة جديدة'),
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            child: SegmentedButton<String>(
              segments: const [
                ButtonSegment(value: 'dua', label: Text('سجل الأدعية')),
                ButtonSegment(value: 'gratitude', label: Text('دفتر النعم')),
              ],
              selected: {_filterType},
              onSelectionChanged: (s) => setState(() => _filterType = s.first),
            ),
          ),
          Expanded(
            child: StreamBuilder<List<DuaJournalEntry>>(
              stream: widget.database.watchJournal(type: _filterType),
              builder: (context, snapshot) {
                final entries = snapshot.data ?? const [];
                if (entries.isEmpty) {
                  return Center(
                    child: Text(
                      _filterType == 'dua' ? 'اكتب أول دعاء ترجوه من الله بقلب مطمئن.' : 'دوّن نعمة واحدة صغيرة اليوم لتزيدها شكراً.',
                      style: TextStyle(color: p.textSecondary),
                    ),
                  );
                }
                return ListView.builder(
                  padding: const EdgeInsets.fromLTRB(20, 8, 20, 90),
                  itemCount: entries.length,
                  itemBuilder: (context, index) {
                    final item = entries[index];
                    final isAnswered = item.status == 'answered';
                    return Card(
                      margin: const EdgeInsets.only(bottom: 10),
                      child: ListTile(
                        title: Text(item.title, style: const TextStyle(fontWeight: FontWeight.w700)),
                        subtitle: Padding(padding: const EdgeInsets.only(top: 4), child: Text(item.body)),
                        trailing: _filterType == 'dua'
                            ? FilterChip(
                                label: Text(isAnswered ? 'مُجاب ✓' : 'قيد الدعاء'),
                                selected: isAnswered,
                                onSelected: (v) => widget.database.markDuaAnswered(item.id, v),
                              )
                            : Icon(Icons.favorite_rounded, color: p.accent),
                      ),
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  void _showAddSheet() {
    final titleCtrl = TextEditingController();
    final bodyCtrl = TextEditingController();
    showModalBottomSheet(
      context: context,
      isScrollControlled: true,
      builder: (ctx) => Padding(
        padding: EdgeInsets.fromLTRB(20, 20, 20, MediaQuery.of(ctx).viewInsets.bottom + 20),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text(_filterType == 'dua' ? 'إضافة دعاء' : 'تدوين نعمة اليوم', style: Theme.of(ctx).textTheme.titleMedium?.copyWith(fontWeight: FontWeight.w700)),
            const SizedBox(height: 12),
            TextField(controller: titleCtrl, decoration: const InputDecoration(labelText: 'العنوان', border: OutlineInputBorder())),
            const SizedBox(height: 10),
            TextField(controller: bodyCtrl, maxLines: 3, decoration: const InputDecoration(labelText: 'التفاصيل', border: OutlineInputBorder())),
            const SizedBox(height: 14),
            FilledButton(
              onPressed: () async {
                if (titleCtrl.text.trim().isEmpty) return;
                await widget.database.addJournalEntry(title: titleCtrl.text.trim(), body: bodyCtrl.text.trim(), entryType: _filterType);
                if (ctx.mounted) Navigator.pop(ctx);
              },
              child: const Text('حفظ'),
            ),
          ],
        ),
      ),
    );
  }
}
