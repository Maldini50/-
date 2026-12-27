import 'dart:math' as math;
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_compass/flutter_compass.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../../../core/theme/sakeenah_palette.dart';
import '../../../prayer_times/presentation/controllers/prayer_times_controller.dart';

class QiblaScreen extends ConsumerStatefulWidget {
  const QiblaScreen({super.key});

  @override
  ConsumerState<QiblaScreen> createState() => _QiblaScreenState();
}

class _QiblaScreenState extends ConsumerState<QiblaScreen> {
  bool _wasAligned = false;
  double _manualHeading = 0;

  @override
  Widget build(BuildContext context) {
    final p = context.sakeenah;
    final prayerState = ref.watch(prayerTimesProvider);
    final qiblaAngle = prayerState.qiblaAngle;

    return Scaffold(
      appBar: AppBar(title: const Text('بوصلة القبلة')),
      body: StreamBuilder<CompassEvent>(
        stream: FlutterCompass.events,
        builder: (context, snapshot) {
          final hasSensor = snapshot.hasData && snapshot.data?.heading != null;
          final heading = hasSensor ? snapshot.data!.heading! : _manualHeading;
          final delta = ((qiblaAngle - heading + 540) % 360) - 180;
          final isAligned = delta.abs() <= 3;

          if (isAligned && !_wasAligned) HapticFeedback.mediumImpact();
          _wasAligned = isAligned;

          return Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                  decoration: BoxDecoration(
                    color: isAligned ? p.primary : p.surfaceElevated,
                    borderRadius: BorderRadius.circular(20),
                  ),
                  child: Text(
                    isAligned ? 'أنت متجه الآن نحو القبلة ✓' : 'زاوية القبلة: ${qiblaAngle.toStringAsFixed(1)}°',
                    style: TextStyle(fontWeight: FontWeight.w700, color: isAligned ? Colors.white : p.textPrimary),
                  ),
                ),
                const SizedBox(height: 36),
                SizedBox(
                  width: 260,
                  height: 260,
                  child: Stack(
                    alignment: Alignment.center,
                    children: [
                      Transform.rotate(
                        angle: -heading * (math.pi / 180),
                        child: Container(
                          decoration: BoxDecoration(
                            shape: BoxShape.circle,
                            color: p.surface,
                            border: Border.all(color: isAligned ? p.primary : p.border, width: isAligned ? 3 : 2),
                          ),
                          child: const Center(
                            child: Align(
                              alignment: Alignment.topCenter,
                              child: Padding(
                                padding: EdgeInsets.only(top: 12),
                                child: Text('شمال', style: TextStyle(fontSize: 12, fontWeight: FontWeight.w700)),
                              ),
                            ),
                          ),
                        ),
                      ),
                      Transform.rotate(
                        angle: delta * (math.pi / 180),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Icon(Icons.navigation_rounded, size: 74, color: isAligned ? p.primary : p.accent),
                            const SizedBox(height: 52),
                          ],
                        ),
                      ),
                      CircleAvatar(radius: 20, backgroundColor: p.primarySoft, child: Icon(Icons.mosque_rounded, color: p.primary)),
                    ],
                  ),
                ),
                const SizedBox(height: 32),
                Text(prayerState.cityLabel, style: TextStyle(color: p.textSecondary, fontSize: 13)),
                if (!hasSensor) ...[
                  const SizedBox(height: 16),
                  Text(
                    'لا يتوفر مستشعر بوصلة على هذا الجهاز/المحاكي — استخدم شريط المعايرة اليدوية:',
                    textAlign: TextAlign.center,
                    style: TextStyle(fontSize: 12, color: p.textSecondary),
                  ),
                  Slider(value: _manualHeading, min: 0, max: 360, onChanged: (v) => setState(() => _manualHeading = v)),
                ],
              ],
            ),
          );
        },
      ),
    );
  }
}
