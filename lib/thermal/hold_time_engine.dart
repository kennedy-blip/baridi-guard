import 'dart:math';

enum RiskTier { safe, watch, criticalBreach, unavailable }
class HoldTimeEstimate {
  const HoldTimeEstimate(this.hoursRemaining, this.tier, this.message);
  final double? hoursRemaining;
  final RiskTier tier;
  final String message;
}
class HoldTimeEngine {
  /// Simplified first-order warming estimate. Not a validated vaccine stability model.
  static HoldTimeEstimate estimate({required double currentC, required double upperLimitC, required double ambientC, required double insulationFactor, required double doorOpeningsPerHour}) {
    final values = [currentC, upperLimitC, ambientC, insulationFactor, doorOpeningsPerHour];
    if (values.any((v) => !v.isFinite) || insulationFactor <= 0 || doorOpeningsPerHour < 0) return const HoldTimeEstimate(null, RiskTier.unavailable, 'Check model inputs.');
    if (currentC >= upperLimitC) return const HoldTimeEstimate(0, RiskTier.criticalBreach, 'Limit reached. Follow excursion procedure.');
    if (ambientC <= upperLimitC) return const HoldTimeEstimate(null, RiskTier.safe, 'No crossing predicted by this simplified model.');
    final tau = 5.0 * insulationFactor / (1 + doorOpeningsPerHour * .12);
    final hours = max(0.0, tau * log((ambientC-currentC)/(ambientC-upperLimitC)));
    final tier = hours < 2 ? RiskTier.criticalBreach : hours < 6 ? RiskTier.watch : RiskTier.safe;
    return HoldTimeEstimate(hours, tier, tier == RiskTier.safe ? 'Continue monitoring.' : tier == RiskTier.watch ? 'Prepare contingency actions and increase checks.' : 'Urgent: follow facility escalation and transfer protocol.');
  }
}
