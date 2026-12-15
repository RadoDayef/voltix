enum DeadlineStatus { safe, tight, risky }

class DeadlineCheckState {
  const DeadlineCheckState({
    required this.shape,
    required this.rate,
    required this.deadline,
    required this.probability,
    required this.expected,
    required this.percentile80,
    required this.percentile95,
  });

  final double shape, rate, deadline;
  final double probability, expected, percentile80, percentile95;
}

extension DeadlineCheckStateExtensions on DeadlineCheckState {
  int get probabilityPercent => (probability * 100).round();

  DeadlineStatus get status {
    if (probability >= 0.65) return DeadlineStatus.safe;
    if (probability >= 0.45) return DeadlineStatus.tight;
    return DeadlineStatus.risky;
  }

  String get verdict {
    if (probability >= 0.85) return "Almost certainly on time";
    if (probability >= 0.65) return "Likely on time — keep a buffer";
    if (probability >= 0.45) return "Too close to call";
    if (probability >= 0.25) return "Likely late — add buffer";
    return "Almost certainly late";
  }
}
