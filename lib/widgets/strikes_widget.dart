// lib/widgets/strikes_widget.dart
import 'package:flutter/material.dart';

class StrikesWidget extends StatelessWidget {
  final int activeStrikes;

  const StrikesWidget({super.key, required this.activeStrikes});

  @override
  Widget build(BuildContext context) {
    bool hasStrikes = activeStrikes > 0;
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          hasStrikes ? Icons.warning_amber_rounded : Icons.check_circle,
          color: hasStrikes ? Colors.orange : Colors.green,
          size: 30,
        ),
        const SizedBox(height: 8),
        Text(
          '$activeStrikes active Community',
          style: const TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
        const Text(
          'Guidelines strikes',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
          textAlign: TextAlign.center,
        ),
      ],
    );
  }
}