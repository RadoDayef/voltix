import 'dart:math';

import 'package:voltix/features/reality_check/data/models/product.dart';

class RealityCheckRepo {
  const RealityCheckRepo();

  static final int _samples = 20000;

  double probabilityFirstIsBetter(Product first, Product second) {
    final Random random = Random(7);
    int wins = 0;
    for (int i = 0; i < _samples; i++) {
      final double firstSample = random.beta(
        first.likesWithPrior,
        first.dislikesWithPrior,
      );
      final double secondSample = random.beta(
        second.likesWithPrior,
        second.dislikesWithPrior,
      );
      if (firstSample > secondSample) wins++;
    }
    return wins / _samples;
  }

  static double betaPdf(double x, double a, double b) {
    if (x < 0 || x > 1) return 0;
    if (x == 0) return a == 1 ? b : 0;
    if (x == 1) return b == 1 ? a : 0;
    final double logBeta = a.lnGamma + b.lnGamma - (a + b).lnGamma;
    return exp((a - 1) * log(x) + (b - 1) * log(1 - x) - logBeta);
  }
}

extension _LnGamma on double {
  double get lnGamma {
    if (this < 0.5) return log(pi / sin(pi * this)) - (1 - this).lnGamma;
    final double z = this - 1;
    final List<double> c = [
      0.99999999999980993,
      676.5203681218851,
      -1259.1392167224028,
      771.32342877765313,
      -176.61502916214059,
      12.507343278686905,
      -0.13857109526572012,
      9.9843695780195716e-6,
      1.5056327351493116e-7,
    ];
    double x = c[0];
    for (int i = 1; i < 9; i++) {
      x += c[i] / (z + i);
    }
    final double t = z + 7.5;
    return 0.5 * log(2 * pi) + (z + 0.5) * log(t) - t + log(x);
  }
}

extension _RandomSampler on Random {
  double normal() {
    final double u1 = 1 - nextDouble();
    final double u2 = nextDouble();
    return sqrt(-2 * log(u1)) * cos(2 * pi * u2);
  }

  double gamma(double shape) {
    if (shape < 1) return gamma(shape + 1) * pow(nextDouble(), 1 / shape);
    final double d = shape - 1 / 3;
    final double c = 1 / sqrt(9 * d);
    while (true) {
      double x;
      double v;
      do {
        x = normal();
        v = 1 + c * x;
      } while (v <= 0);
      v = v * v * v;
      if (log(nextDouble()) < 0.5 * x * x + d - d * v + d * log(v)) {
        return d * v;
      }
    }
  }

  double beta(double a, double b) {
    final double x = gamma(a);
    final double y = gamma(b);
    return x / (x + y);
  }
}
