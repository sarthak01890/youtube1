// lib/widgets/subscriber_widget.dart
import 'package:flutter/material.dart';

class SubscriberWidget extends StatelessWidget {
  final int currentSubscribers;
  final int requiredSubscribers;

  const SubscriberWidget({
    super.key,
    required this.currentSubscribers,
    required this.requiredSubscribers,
  });

  @override
  Widget build(BuildContext context) {
    bool isCompleted = currentSubscribers >= requiredSubscribers;

    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          isCompleted ? Icons.check_circle : Icons.person_add_alt_1_rounded,
          color: isCompleted ? Colors.green : Colors.grey,
          size: 30,
        ),
        const SizedBox(height: 8),
        Text(
          '$currentSubscribers',
          style: const TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
        ),
        Text(
          '$requiredSubscribers required',
          style: TextStyle(color: Colors.grey[600]),
        ),
      ],
    );
  }
}