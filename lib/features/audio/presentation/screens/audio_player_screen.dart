import 'dart:async';
import 'package:flutter/material.dart';
import 'package:just_audio/just_audio.dart';
import '../../../../core/theme/sakeenah_palette.dart';
import '../../domain/recitation_track.dart';

class AudioPlayerScreen extends StatefulWidget {
  const AudioPlayerScreen({super.key});
  @override
  State<AudioPlayerScreen> createState() => _AudioPlayerScreenState();
}

class _AudioPlayerScreenState extends State<AudioPlayerScreen> {
  final AudioPlayer _player = AudioPlayer();
  int _currentIndex = 0;
  double _speed = 1.0;
  bool _repeatOne = false;
  Timer? _sleepTimer;
  int? _sleepMinutesRemaining;

  RecitationTrack get _currentTrack => kRecitationTracks[_currentIndex];

  @override
  void initState() {
    super.initState();
    _loadTrack(0, autoPlay: false);
  }

  Future<void> _loadTrack(int index, {bool autoPlay = true}) async {
    setState(() => _currentIndex = index);
    try {
      await _player.setUrl(kRecitationTracks[index].audioUrl);
      await _player.setSpeed(_speed);
      await _player.setLoopMode(_repeatOne ? LoopMode.one : LoopMode.off);
      if (autoPlay) await _player.play();
    } catch (_) {
      if (mounted) {
        ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('تعذر تحميل التلاوة الآن — تأكد من الاتصال بالإنترنت.')));
      }
    }
  }

  void _setSleepTimer(int? minutes) {
    _sleepTimer?.cancel();
    setState(() => _sleepMinutesRemaining = minutes);
    if (minutes == null) return;
    _sleepTimer = Timer.periodic(const Duration(minutes: 1), (timer) {
      if (!mounted) { timer.cancel(); return; }
      final left = (_sleepMinutesRemaining ?? 1) - 1;
      if (left <= 0) {
        _player.pause();
        timer.cancel();
        setState(() => _sleepMinutesRemaining = null);
      } else {
        setState(() => _sleepMinutesRemaining = left);
      }
    });
  }

  @override
  void dispose() {
    _sleepTimer?.cancel();
    _player.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final p = context.sakeenah;
    return Scaffold(
      appBar: AppBar(
        title: const Text('تلاوات الخشوع'),
        actions: [
          PopupMenuButton<int?>(
            icon: Icon(_sleepMinutesRemaining == null ? Icons.bedtime_outlined : Icons.bedtime_rounded, color: _sleepMinutesRemaining == null ? null : p.primary),
            onSelected: _setSleepTimer,
            itemBuilder: (_) => const [
              PopupMenuItem(value: null, child: Text('إيقاف مؤقت النوم')),
              PopupMenuItem(value: 10, child: Text('بعد 10 دقائق')),
              PopupMenuItem(value: 30, child: Text('بعد 30 دقيقة')),
              PopupMenuItem(value: 60, child: Text('بعد ساعة')),
            ],
          ),
        ],
      ),
      body: Column(
        children: [
          Padding(
            padding: const EdgeInsets.all(20),
            child: Card(
              child: Padding(
                padding: const EdgeInsets.all(22),
                child: Column(
                  children: [
                    CircleAvatar(radius: 36, backgroundColor: p.primarySoft, foregroundColor: p.primary, child: const Icon(Icons.graphic_eq_rounded, size: 36)),
                    const SizedBox(height: 14),
                    Text(_currentTrack.title, style: Theme.of(context).textTheme.titleLarge?.copyWith(fontWeight: FontWeight.w700)),
                    Text(_currentTrack.reciter, style: TextStyle(fontSize: 13, color: p.textSecondary)),
                    if (_sleepMinutesRemaining != null) Chip(label: Text('يتوقف بعد $_sleepMinutesRemaining دقيقة')),
                    StreamBuilder<Duration>(
                      stream: _player.positionStream,
                      builder: (context, posSnap) {
                        final pos = (posSnap.data ?? Duration.zero).inMilliseconds.toDouble();
                        final max = (_player.duration ?? const Duration(seconds: 1)).inMilliseconds.toDouble();
                        return Slider(value: pos.clamp(0.0, max > 0 ? max : 1), max: max > 0 ? max : 1, onChanged: (v) => _player.seek(Duration(milliseconds: v.round())));
                      },
                    ),
                    Row(
                      mainAxisAlignment: MainAxisAlignment.center,
                      children: [
                        IconButton(
                          onPressed: () async { setState(() => _repeatOne = !_repeatOne); await _player.setLoopMode(_repeatOne ? LoopMode.one : LoopMode.off); },
                          icon: Icon(_repeatOne ? Icons.repeat_one_rounded : Icons.repeat_rounded, color: _repeatOne ? p.primary : p.textSecondary),
                        ),
                        IconButton(onPressed: () => _loadTrack((_currentIndex - 1 + kRecitationTracks.length) % kRecitationTracks.length), icon: const Icon(Icons.skip_next_rounded, size: 32)),
                        StreamBuilder<PlayerState>(
                          stream: _player.playerStateStream,
                          builder: (context, snap) {
                            final playing = snap.data?.playing ?? false;
                            return FloatingActionButton(elevation: 0, onPressed: () => playing ? _player.pause() : _player.play(), child: Icon(playing ? Icons.pause_rounded : Icons.play_arrow_rounded, size: 34));
                          },
                        ),
                        IconButton(onPressed: () => _loadTrack((_currentIndex + 1) % kRecitationTracks.length), icon: const Icon(Icons.skip_previous_rounded, size: 32)),
                        TextButton(onPressed: () async { final next = _speed == 1.0 ? 1.25 : (_speed == 1.25 ? 0.75 : 1.0); setState(() => _speed = next); await _player.setSpeed(next); }, child: Text('${_speed}x')),
                      ],
                    ),
                  ],
                ),
              ),
            ),
          ),
          Expanded(
            child: ListView.builder(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              itemCount: kRecitationTracks.length,
              itemBuilder: (context, index) {
                final track = kRecitationTracks[index];
                final selected = index == _currentIndex;
                return Card(
                  margin: const EdgeInsets.only(bottom: 8),
                  color: selected ? p.primarySoft : p.surface,
                  child: ListTile(
                    onTap: () => _loadTrack(index),
                    leading: Icon(selected ? Icons.volume_up_rounded : Icons.play_circle_outline_rounded, color: selected ? p.primary : p.textSecondary),
                    title: Text(track.title, style: const TextStyle(fontWeight: FontWeight.w600)),
                    subtitle: Text(track.reciter),
                    trailing: Text(track.durationLabel, style: TextStyle(fontSize: 12, color: p.textSecondary)),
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
