// lib/models/monetization_status.dart

class MonetizationStatus {
  final int subscribers;
  final int watchHours;
  final bool isTwoStepVerified;
  final int activeStrikes;

  MonetizationStatus({
    required this.subscribers,
    required this.watchHours,
    required this.isTwoStepVerified,
    required this.activeStrikes,
  });

  // <<< YEH NAYA METHOD ADD KAREIN >>>
  MonetizationStatus copyWith({
    int? subscribers,
    int? watchHours,
    bool? isTwoStepVerified,
    int? activeStrikes,
  }) {
    return MonetizationStatus(
      subscribers: subscribers ?? this.subscribers,
      watchHours: watchHours ?? this.watchHours,
      isTwoStepVerified: isTwoStepVerified ?? this.isTwoStepVerified,
      activeStrikes: activeStrikes ?? this.activeStrikes,
    );
  }
}