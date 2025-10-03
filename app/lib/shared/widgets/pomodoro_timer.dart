import 'dart:async';
import 'package:flutter/material.dart';
import '../../../core/constants/app_colors.dart';
import '../../../core/constants/app_strings.dart';
import '../../../shared/widgets/cosmic_button.dart';

class PomodoroTimer extends StatefulWidget {
  final int initialMinutes;
  const PomodoroTimer({super.key, this.initialMinutes = 25});

  @override
  State<PomodoroTimer> createState() => _PomodoroTimerState();
}

class _PomodoroTimerState extends State<PomodoroTimer> {
  late int _totalSeconds;     // durata target in secondi
  late int _secondsLeft;      // tempo residuo
  Timer? _ticker;
  bool _running = false;

  final _presets = const [5, 15, 25, 45, 60];

  @override
  void initState() {
    super.initState();
    _totalSeconds = widget.initialMinutes * 60;
    _secondsLeft = _totalSeconds;
  }

  @override
  void dispose() {
    _ticker?.cancel();
    super.dispose();
  }

  void _setPreset(int minutes) {
    _ticker?.cancel();
    setState(() {
      _running = false;
      _totalSeconds = minutes * 60;
      _secondsLeft = _totalSeconds;
    });
  }

  void _toggle() {
    if (_running) {
      _ticker?.cancel();
      setState(() => _running = false);
      return;
    }
    setState(() => _running = true);
    _ticker = Timer.periodic(const Duration(seconds: 1), (t) {
      if (_secondsLeft <= 1) {
        t.cancel();
        setState(() {
          _secondsLeft = 0;
          _running = false;
        });
        return;
      }
      setState(() => _secondsLeft--);
    });
  }

  void _reset() {
    _ticker?.cancel();
    setState(() {
      _running = false;
      _secondsLeft = _totalSeconds;
    });
  }

  String _fmt(int s) {
    final m = s ~/ 60;
    final r = s % 60;
    final mm = m.toString().padLeft(2, '0');
    final rr = r.toString().padLeft(2, '0');
    return '$mm:$rr';
  }

  @override
  Widget build(BuildContext context) {
    final progress = 1 - (_secondsLeft / _totalSeconds);
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.white.withOpacity(0.04),
        borderRadius: BorderRadius.circular(24),
        border: Border.all(color: Colors.white.withOpacity(0.10)),
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          // Cerchio timer
          SizedBox(
            height: 220,
            width: double.infinity,
            child: Center(
              child: Stack(
                alignment: Alignment.center,
                children: [
                  SizedBox(
                    height: 180, width: 180,
                    child: CircularProgressIndicator(
                      value: progress.isNaN ? 0 : progress,
                      strokeWidth: 10,
                      backgroundColor: Colors.white.withOpacity(0.08),
                      valueColor: AlwaysStoppedAnimation<Color>(AppColors.lightSpace),
                    ),
                  ),
                  Text(
                    _fmt(_secondsLeft),
                    style: const TextStyle(
                      color: Colors.white,
                      fontSize: 44,
                      fontWeight: FontWeight.w900,
                      letterSpacing: 1.5,
                    ),
                  ),
                ],
              ),
            ),
          ),
          const SizedBox(height: 12),

          // Preset durate
          SingleChildScrollView(
            scrollDirection: Axis.horizontal,
            child: Row(
              children: _presets.map((m) {
                final selected = _totalSeconds == m * 60 && !_running;
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: ChoiceChip(
                    label: Text('${m}ʼ'),
                    selected: selected,
                    onSelected: _running ? null : (_) => _setPreset(m),
                    selectedColor: Colors.white.withOpacity(0.20),
                    backgroundColor: Colors.white.withOpacity(0.08),
                    labelStyle: TextStyle(
                      color: Colors.white.withOpacity(selected ? 1 : 0.9),
                      fontWeight: FontWeight.w600,
                    ),
                    shape: StadiumBorder(
                      side: BorderSide(
                        color: Colors.white.withOpacity(selected ? 0.35 : 0.15),
                      ),
                    ),
                  ),
                );
              }).toList(),
            ),
          ),
          const SizedBox(height: 16),

          // CTA start/pause
          CosmicButton(
            text: _running ? '⏸  Pausa' : '🚀  ${AppStrings.timerStart}',
            onPressed: _toggle,
          ),
          const SizedBox(height: 8),

          // Reset
          TextButton(
            onPressed: _running ? null : _reset,
            child: const Text('Reset', style: TextStyle(color: Colors.white70)),
          ),
        ],
      ),
    );
  }
}
