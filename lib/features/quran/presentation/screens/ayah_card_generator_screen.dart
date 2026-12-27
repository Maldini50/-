import 'dart:io';
import 'dart:typed_data';
import 'dart:ui' as ui;

import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:path/path.dart' as p;
import 'package:path_provider/path_provider.dart';

import '../../../../core/theme/sakeenah_theme.dart';
import '../../../../core/widgets/islamic_pattern_painter.dart';

class _CardStyle {
  const _CardStyle({required this.name, required this.start, required this.end, required this.textColor, required this.patternColor});
  final String name;
  final Color start;
  final Color end;
  final Color textColor;
  final Color patternColor;
}

const List<_CardStyle> _kCardStyles = [
  _CardStyle(name: 'زمردي', start: Color(0xFF185A4B), end: Color(0xFF2C826E), textColor: Colors.white, patternColor: Color(0x18FFFFFF)),
  _CardStyle(name: 'فجر نيلي', start: Color(0xFF2C426B), end: Color(0xFF4F6999), textColor: Colors.white, patternColor: Color(0x18FFFFFF)),
  _CardStyle(name: 'عاجي هادئ', start: Color(0xFFF8F6F1), end: Color(0xFFEAE3D5), textColor: Color(0xFF1F2B27), patternColor: Color(0x161F6E5C)),
  _CardStyle(name: 'كهرمان غروب', start: Color(0xFF6E3326), end: Color(0xFFC26E3F), textColor: Colors.white, patternColor: Color(0x18FFFFFF)),
  _CardStyle(name: 'ليلي فاخر', start: Color(0xFF0A0F12), end: Color(0xFF172726), textColor: Color(0xFFEDF1F0), patternColor: Color(0x186BB39B)),
];

class AyahCardGeneratorScreen extends StatefulWidget {
  const AyahCardGeneratorScreen({
    super.key,
    this.initialAyah = 'أَلَا بِذِكْرِ اللَّهِ تَطْمَئِنُّ الْقُلُوبُ',
    this.initialReference = 'سورة الرعد • الآية 28',
  });
  final String initialAyah;
  final String initialReference;

  @override
  State<AyahCardGeneratorScreen> createState() => _AyahCardGeneratorScreenState();
}

class _AyahCardGeneratorScreenState extends State<AyahCardGeneratorScreen> {
  final GlobalKey _boundaryKey = GlobalKey();
  late final TextEditingController _ayahCtrl;
  late final TextEditingController _refCtrl;
  int _styleIndex = 0;
  double _fontSize = 26;
  bool _exporting = false;

  @override
  void initState() {
    super.initState();
    _ayahCtrl = TextEditingController(text: widget.initialAyah);
    _refCtrl = TextEditingController(text: widget.initialReference);
  }

  @override
  void dispose() {
    _ayahCtrl.dispose();
    _refCtrl.dispose();
    super.dispose();
  }

  Future<void> _exportCardAsPng() async {
    setState(() => _exporting = true);
    try {
      final boundary = _boundaryKey.currentContext?.findRenderObject() as RenderRepaintBoundary?;
      if (boundary == null) return;
      final ui.Image image = await boundary.toImage(pixelRatio: 3.0);
      final ByteData? byteData = await image.toByteData(format: ui.ImageByteFormat.png);
      if (byteData == null) return;
      final dir = await getApplicationDocumentsDirectory();
      final fileName = 'sakeenah_ayah_${DateTime.now().millisecondsSinceEpoch}.png';
      final file = File(p.join(dir.path, fileName));
      await file.writeAsBytes(byteData.buffer.asUint8List());
      if (!mounted) return;
      ScaffoldMessenger.of(context).showSnackBar(SnackBar(content: Text('تم حفظ البطاقة بدقة عالية: $fileName')));
    } finally {
      if (mounted) setState(() => _exporting = false);
    }
  }

  @override
  Widget build(BuildContext context) {
    final style = _kCardStyles[_styleIndex];
    return Scaffold(
      appBar: AppBar(title: const Text('تصميم بطاقة آية')),
      body: ListView(
        padding: const EdgeInsets.all(20),
        children: [
          RepaintBoundary(
            key: _boundaryKey,
            child: AspectRatio(
              aspectRatio: 4 / 5,
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(24),
                  gradient: LinearGradient(begin: Alignment.topRight, end: Alignment.bottomLeft, colors: [style.start, style.end]),
                ),
                clipBehavior: Clip.antiAlias,
                child: Stack(
                  children: [
                    Positioned.fill(child: CustomPaint(painter: IslamicPatternPainter(color: style.patternColor))),
                    Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 28, vertical: 34),
                      child: Column(
                        mainAxisAlignment: MainAxisAlignment.center,
                        children: [
                          const Spacer(),
                          Text('﴿${_ayahCtrl.text.trim()}﴾', textAlign: TextAlign.center, style: SakeenahTheme.quranTextStyle(fontSize: _fontSize, color: style.textColor, height: 2.0)),
                          const SizedBox(height: 18),
                          Text(_refCtrl.text.trim(), style: TextStyle(fontSize: 13, color: style.textColor.withValues(alpha: 0.78), fontWeight: FontWeight.w600)),
                          const Spacer(),
                          Text('سكينة', style: TextStyle(fontSize: 12, color: style.textColor.withValues(alpha: 0.55))),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          const SizedBox(height: 18),
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: List.generate(_kCardStyles.length, (i) => Padding(
                padding: const EdgeInsets.only(left: 8),
                child: ChoiceChip(label: Text(_kCardStyles[i].name), selected: _styleIndex == i, onSelected: (_) => setState(() => _styleIndex = i)),
              )),
            ),
          ),
          const SizedBox(height: 12),
          Row(children: [const Text('حجم الخط:'), Expanded(child: Slider(value: _fontSize, min: 18, max: 36, onChanged: (v) => setState(() => _fontSize = v)))]),
          TextField(controller: _ayahCtrl, maxLines: 2, onChanged: (_) => setState(() {}), decoration: const InputDecoration(labelText: 'نص الآية', border: OutlineInputBorder())),
          const SizedBox(height: 10),
          TextField(controller: _refCtrl, onChanged: (_) => setState(() {}), decoration: const InputDecoration(labelText: 'اسم السورة ورقم الآية', border: OutlineInputBorder())),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: _exporting ? null : _exportCardAsPng,
            icon: _exporting ? const SizedBox(width: 18, height: 18, child: CircularProgressIndicator(strokeWidth: 2)) : const Icon(Icons.download_rounded),
            label: const Text('حفظ البطاقة كصورة PNG عالية الدقة'),
          ),
        ],
      ),
    );
  }
}
