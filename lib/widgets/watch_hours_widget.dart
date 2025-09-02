// lib/widgets/watch_hours_widget.dart
import 'package:flutter/material.dart';

class WatchHoursWidget extends StatelessWidget {
  final int currentWatchHours;
  final int requiredWatchHours;

  const WatchHoursWidget({
    super.key,
    required this.currentWatchHours,
    required this.requiredWatchHours,
  });

  @override
  Widget build(BuildContext context) {
    double progress = currentWatchHours / requiredWatchHours;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        SizedBox(
          height: 35,
          width: 35,
          child: CircularProgressIndicator(
            value: progress,
            strokeWidth: 5,
            backgroundColor: Colors.grey[300],
            valueColor: const AlwaysStoppedAnimation<Color>(Colors.blue),
          ),
        ),
        const SizedBox(height: 8),
        Text(
          '$currentWatchHours',
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        Text(
          '$requiredWatchHours required',
          style: TextStyle(color: Colors.grey[600]),
        ),
      ],
    );
  }
}