import 'dart:async';
import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';

class FocusModeScreen extends StatefulWidget {
  const FocusModeScreen({super.key});

  @override
  State<FocusModeScreen> createState() => _FocusModeScreenState();
}

class _FocusModeScreenState extends State<FocusModeScreen> {
  bool _isFocusing = false;
  int _focusDurationMinutes = 25;
  int _remainingSeconds = 25 * 60;
  Timer? _timer;

  void _startFocus() {
    setState(() {
      _isFocusing = true;
      _remainingSeconds = _focusDurationMinutes * 60;
    });
    _timer = Timer.periodic(const Duration(seconds: 1), (timer) {
      if (_remainingSeconds > 0) {
        setState(() {
          _remainingSeconds--;
        });
      } else {
        _stopFocus();
        // Show completion dialog or notification
      }
    });
  }

  void _stopFocus() {
    _timer?.cancel();
    setState(() {
      _isFocusing = false;
      _remainingSeconds = _focusDurationMinutes * 60;
    });
  }

  String _formatTime(int seconds) {
    final int m = seconds ~/ 60;
    final int s = seconds % 60;
    return '${m.toString().padLeft(2, '0')}:${s.toString().padLeft(2, '0')}';
  }

  @override
  void dispose() {
    _timer?.cancel();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final double progress =
        1.0 - (_remainingSeconds / (_focusDurationMinutes * 60));

    return Scaffold(
      appBar: AppBar(title: const Text('Focus Mode')),
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            CircularPercentIndicator(
              radius: 120.0,
              lineWidth: 12.0,
              percent: _isFocusing ? progress : 0.0,
              center: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Text(
                    _formatTime(_remainingSeconds),
                    style: theme.textTheme.displayMedium?.copyWith(
                      fontWeight: FontWeight.bold,
                    ),
                  ),
                  if (_isFocusing)
                    Text(
                      'Focusing...',
                      style: theme.textTheme.titleMedium?.copyWith(
                        color: Colors.grey,
                      ),
                    ),
                ],
              ),
              progressColor: theme.primaryColor,
              backgroundColor: theme.primaryColor.withOpacity(0.1),
              circularStrokeCap: CircularStrokeCap.round,
              animation: true,
              animateFromLastPercent: true,
            ),
            const SizedBox(height: 48),
            if (!_isFocusing) ...[
              Text('Select Duration', style: theme.textTheme.titleMedium),
              const SizedBox(height: 16),
              Row(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  _buildDurationOption(15),
                  const SizedBox(width: 16),
                  _buildDurationOption(25),
                  const SizedBox(width: 16),
                  _buildDurationOption(45),
                  const SizedBox(width: 16),
                  _buildDurationOption(60),
                ],
              ),
              const SizedBox(height: 32),
              FilledButton.icon(
                onPressed: _startFocus,
                icon: const Icon(Icons.play_arrow),
                label: const Text('Start Focus Session'),
                style: FilledButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 16,
                  ),
                ),
              ),
            ] else
              OutlinedButton.icon(
                onPressed: _stopFocus,
                icon: const Icon(Icons.stop),
                label: const Text('Stop Session'),
                style: OutlinedButton.styleFrom(
                  padding: const EdgeInsets.symmetric(
                    horizontal: 32,
                    vertical: 16,
                  ),
                  foregroundColor: theme.colorScheme.error,
                ),
              ),
          ],
        ),
      ),
    );
  }

  Widget _buildDurationOption(int minutes) {
    final isSelected = _focusDurationMinutes == minutes;
    return InkWell(
      onTap: () {
        setState(() {
          _focusDurationMinutes = minutes;
          _remainingSeconds = minutes * 60;
        });
      },
      borderRadius: BorderRadius.circular(8),
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        decoration: BoxDecoration(
          color: isSelected
              ? Theme.of(context).primaryColor
              : Colors.transparent,
          border: Border.all(
            color: isSelected ? Theme.of(context).primaryColor : Colors.grey,
          ),
          borderRadius: BorderRadius.circular(8),
        ),
        child: Text(
          '$minutes m',
          style: TextStyle(
            color: isSelected
                ? Colors.white
                : Theme.of(context).textTheme.bodyMedium?.color,
            fontWeight: FontWeight.bold,
          ),
        ),
      ),
    );
  }
}
