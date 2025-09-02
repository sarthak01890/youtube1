// lib/widgets/verification_widget.dart
import 'package:flutter/material.dart'; // <<-- यहाँ गलती ठीक कर दी गई है

class VerificationWidget extends StatelessWidget {
  final bool isEnabled;
  final VoidCallback onTurnOn;

  const VerificationWidget({
    super.key,
    required this.isEnabled,
    required this.onTurnOn,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        Icon(
          isEnabled ? Icons.check_circle : Icons.lock_outline,
          color: isEnabled ? Colors.green : Colors.blue,
          size: 30,
        ),
        const SizedBox(height: 8),
        const Text(
          '2-Step Verification',
          style: TextStyle(fontSize: 14, fontWeight: FontWeight.bold),
        ),
        const SizedBox(height: 4),
        if (!isEnabled)
          TextButton(
            onPressed: onTurnOn,
            child: const Text('Turn on now'),
          ),
      ],
    );
  }
}