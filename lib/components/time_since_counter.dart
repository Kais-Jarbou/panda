import 'dart:async';
import 'package:flutter/material.dart';

class TimeSinceCounter extends StatefulWidget {
  final DateTime startDate;
  final String title;
  final String subtitle;

  const TimeSinceCounter({
    super.key,
    required this.startDate,
    this.title = "Together since",
    this.subtitle = "Every second with you matters 🤍",
  });

  @override
  State<TimeSinceCounter> createState() => _TimeSinceCounterState();
}

class _TimeSinceCounterState extends State<TimeSinceCounter> {
  late Timer _timer;
  late Duration _diff;

  @override
  void initState() {
    super.initState();
    _updateDiff();
    _timer = Timer.periodic(const Duration(seconds: 1), (_) {
      _updateDiff();
    });
  }

  void _updateDiff() {
    final now = DateTime.now();
    setState(() {
      _diff = now.difference(widget.startDate);
    });
  }

  @override
  void dispose() {
    _timer.cancel();
    super.dispose();
  }

  String get days => _diff.inDays.toString();
  String get hours => (_diff.inHours % 24).toString().padLeft(2, '0');
  String get minutes => (_diff.inMinutes % 60).toString().padLeft(2, '0');
  String get seconds => (_diff.inSeconds % 60).toString().padLeft(2, '0');

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0F2027), Color(0xFF203A43), Color(0xFF2C5364)],
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
        ),
        borderRadius: BorderRadius.circular(24),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withAlpha(75),
            blurRadius: 12,
            offset: const Offset(0, 6),
          ),
        ],
      ),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            widget.title,
            style: const TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 6),
          Text(
            widget.subtitle,
            textAlign: TextAlign.center,
            style: TextStyle(color: Colors.white.withAlpha(180), fontSize: 12),
          ),
          const SizedBox(height: 20),

          // TIMER ROW
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceEvenly,
            children: [
              _buildTimeBox(days, "Days"),
              _buildTimeBox(hours, "Hours"),
              _buildTimeBox(minutes, "Min"),
              _buildTimeBox(seconds, "Sec"),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildTimeBox(String value, String label) {
    return Column(
      children: [
        Text(
          value,
          style: const TextStyle(
            color: Colors.white,
            fontSize: 22,
            fontWeight: FontWeight.bold,
          ),
        ),
        const SizedBox(height: 4),
        Text(
          label,
          style: TextStyle(color: Colors.white.withAlpha(180), fontSize: 11),
        ),
      ],
    );
  }
}
