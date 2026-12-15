import 'dart:math' as math;

import 'package:voltix/features/deadline_check/logic/deadline_check_cubit/deadline_check_state.dart';

/// Gamma distribution math for deadline predictions.
///
/// Shape `k` = number of events, rate `λ` = events per hour.
/// The finish time follows Gamma(k, λ), so P(finish ≤ t) is the regularized
/// lower incomplete gamma function P(k, λt).
class DeadlineCheckRepo {
  const DeadlineCheckRepo();

  static const double minShape = 1;
  static const double maxShape = 12;
  static const double minRate = 0.1;
  static const double maxRate = 3;
  static const double minDeadline = 0.5;
  static const double maxDeadline = 30;

  DeadlineCheckState state({
    required double shape,
    required double rate,
    required double deadline,
  }) {
    return DeadlineCheckState(
      shape: shape,
      rate: rate,
      deadline: deadline,
      probability: gammaCdf(deadline, shape, rate),
      expected: shape / rate,
      percentile80: gammaQuantile(0.8, shape, rate),
      percentile95: gammaQuantile(0.95, shape, rate),
    );
  }

  static double gammaPdf(double x, double shape, double rate) {
    if (x <= 0 || shape <= 0 || rate <= 0) return 0;
    final double logPdf =
        shape * math.log(rate) +
        (shape - 1) * math.log(x) -
        rate * x -
        lnGamma(shape);
    final double result = math.exp(logPdf);
    return result.isFinite ? result : 0;
  }

  static double gammaCdf(double x, double shape, double rate) {
    if (x <= 0 || shape <= 0 || rate <= 0) return 0;
    return regularizedGammaP(shape, rate * x);
  }

  static double gammaQuantile(double p, double shape, double rate) {
    if (p <= 0 || shape <= 0 || rate <= 0) return 0;
    if (p >= 1) return double.infinity;

    double low = 0;
    double high = math.max(1, shape / rate);
    while (gammaCdf(high, shape, rate) < p && high < 1e7) {
      high *= 2;
    }
    for (int i = 0; i < 90; i++) {
      final double mid = (low + high) / 2;
      if (gammaCdf(mid, shape, rate) < p) {
        low = mid;
      } else {
        high = mid;
      }
    }
    return (low + high) / 2;
  }

  /// Regularized lower incomplete gamma P(a, x) via series / continued fraction.
  static double regularizedGammaP(double a, double x) {
    if (x <= 0) return 0;
    if (x < a + 1) return _seriesP(a, x).clamp(0.0, 1.0);
    return (1 - _continuedFractionQ(a, x)).clamp(0.0, 1.0);
  }

  static double _seriesP(double a, double x) {
    double ap = a;
    double del = 1 / a;
    double sum = del;
    for (int i = 1; i <= 200; i++) {
      ap += 1;
      del *= x / ap;
      sum += del;
      if (del.abs() < sum.abs() * 1e-12) break;
    }
    return sum * math.exp(-x + a * math.log(x) - lnGamma(a));
  }

  static double _continuedFractionQ(double a, double x) {
    const double tiny = 1e-300;
    double b = x + 1 - a;
    double c = 1 / tiny;
    double d = 1 / b;
    double h = d;
    for (int i = 1; i <= 200; i++) {
      final double an = -i * (i - a);
      b += 2;
      d = an * d + b;
      if (d.abs() < tiny) d = tiny;
      c = b + an / c;
      if (c.abs() < tiny) c = tiny;
      d = 1 / d;
      final double del = d * c;
      h *= del;
      if ((del - 1).abs() < 1e-12) break;
    }
    return math.exp(-x + a * math.log(x) - lnGamma(a)) * h;
  }

  /// Lanczos approximation, same coefficients used by the Math Lab.
  static double lnGamma(double n) {
    if (n < 0.5)
      return math.log(math.pi / math.sin(math.pi * n)) - lnGamma(1 - n);
    const List<double> coefficients = [
      676.5203681218851,
      -1259.1392167224028,
      771.32342877765313,
      -176.61502916214059,
      12.507343278686905,
      -0.13857109526572012,
      9.9843695780195716e-6,
      1.5056327351493116e-7,
    ];
    double z = n - 1;
    double x = 0.99999999999980993;
    for (int i = 0; i < coefficients.length; i++) {
      x += coefficients[i] / (z + i + 1);
    }
    final double t = z + coefficients.length - 0.5;
    return 0.5 * math.log(2 * math.pi) +
        (z + 0.5) * math.log(t) -
        t +
        math.log(x);
  }
}
