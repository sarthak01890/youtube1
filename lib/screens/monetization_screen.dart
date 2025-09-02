// lib/screens/monetization_screen.dart

import 'package:flutter/material.dart';
import '../models/monetization_status.dart';
import '../widgets/subscriber_widget.dart';
import '../widgets/watch_hours_widget.dart';
import '../widgets/verification_widget.dart';
import '../widgets/strikes_widget.dart';

class MonetizationScreen extends StatefulWidget {
  const MonetizationScreen({super.key});

  @override
  State<MonetizationScreen> createState() => _MonetizationScreenState();
}

class _MonetizationScreenState extends State<MonetizationScreen> {
  MonetizationStatus status = MonetizationStatus(
    subscribers: 1150,
    watchHours: 2344,
    isTwoStepVerified: false,
    activeStrikes: 0,
  );

  final int requiredSubscribers = 1000;
  final int requiredWatchHours = 4000;


  void _addSubs() {
    setState(() {
      status = status.copyWith(subscribers: status.subscribers + 50);
    });
  }

  void _addWatchHours() {
    setState(() {
      status = status.copyWith(watchHours: status.watchHours + 100);
    });
  }

  void _toggleVerification() {
    setState(() {
      status = status.copyWith(isTwoStepVerified: !status.isTwoStepVerified);
    });
  }

  bool get isEligibleForApplying {
    return status.subscribers >= requiredSubscribers &&
        status.watchHours >= requiredWatchHours &&
        status.isTwoStepVerified &&
        status.activeStrikes == 0;
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SingleChildScrollView(
        child: Padding(
          padding: const EdgeInsets.all(20.0),
          child: Column(
            children: [
              const SizedBox(height: 50),
              // <<< SIRF YAHAN BADLAV KIYA GAYA HAI >>>
              Image.asset(
                'assets/images/img.png', // Aapki file ka naam
                height: 150,

              ),
              const SizedBox(height: 20),
              const Text('Grow with me', style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold)),
              const SizedBox(height: 25),
              Card(
                elevation: 2,
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                child: Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: GridView.count(
                    crossAxisCount: 2,
                    shrinkWrap: true,
                    physics: const NeverScrollableScrollPhysics(),
                    crossAxisSpacing: 16,
                    mainAxisSpacing: 16,
                    childAspectRatio: 1.4,
                    children: [
                      SubscriberWidget(
                        currentSubscribers: status.subscribers,
                        requiredSubscribers: requiredSubscribers,
                      ),
                      WatchHoursWidget(
                        currentWatchHours: status.watchHours,
                        requiredWatchHours: requiredWatchHours,
                      ),
                      VerificationWidget(
                        isEnabled: status.isTwoStepVerified,
                        onTurnOn: _toggleVerification,
                      ),
                      StrikesWidget(activeStrikes: status.activeStrikes),
                    ],
                  ),
                ),
              ),
              const SizedBox(height: 20),
              if (isEligibleForApplying)
                ElevatedButton(
                  onPressed: () {},
                  child: const Text("APPLY NOW"),
                )
              else
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.check_circle_outline, color: Colors.grey[600]),
                    const SizedBox(width: 8),
                    Text(
                      "We'll send you an email when you're eligible to apply",
                      style: TextStyle(color: Colors.grey[800]),
                    ),
                  ],
                ),
              const SizedBox(height: 30),
              const Text("--- For Testing Only ---", style: TextStyle(color: Colors.grey)),
              const SizedBox(height: 10),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                children: [
                  ElevatedButton(onPressed: _addSubs, child: const Text("Add 50 Subs")),
                  ElevatedButton(onPressed: _addWatchHours, child: const Text("Add 100 Hours")),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}