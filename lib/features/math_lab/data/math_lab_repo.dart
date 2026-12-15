import 'dart:math' as math;

import 'package:voltix/core/extensions/num_extensions.dart';
import 'package:voltix/core/network/api_result.dart';

class MathLabRepo {
  Future<ApiResult<double>> calculateBeta(String mValue, String nValue) async {
    final double? m = double.tryParse(mValue.trim());
    final double? n = double.tryParse(nValue.trim());
    if (m == null || n == null) {
      return ApiResult.failure("Please enter valid values for m and n.");
    } else if (!m.isFinite || !n.isFinite || m <= 0 || n <= 0) {
      return ApiResult.failure("Beta is undefined for non-positive integers.");
    } else {
      try {
        await Future.delayed(2.sec);
        final result =
            MathLabRepo.gamma(m) *
            MathLabRepo.gamma(n) /
            MathLabRepo.gamma(m + n);
        if (!result.isFinite) {
          return ApiResult.failure(
            "The result is outside the supported range.",
          );
        } else {
          return ApiResult.success(result);
        }
      } catch (_) {
        return ApiResult.failure("Unable to calculate Beta for those values.");
      }
    }
  }

  Future<ApiResult<double>> calculateGamma(String n) async {
    final value = double.tryParse(n.trim());
    if (value == null || !value.isFinite) {
      return ApiResult.failure("Please enter a valid number.");
    } else if (value <= 0 && value == value.truncateToDouble()) {
      return ApiResult.failure("Gamma is undefined for non-positive integers.");
    } else {
      try {
        await Future.delayed(2.sec);
        final result = gamma(value);
        if (!result.isFinite) {
          return ApiResult.failure(
            "The result is outside the supported range.",
          );
        } else {
          return ApiResult.success(result);
        }
      } catch (_) {
        return ApiResult.failure("Unable to calculate Gamma for this value.");
      }
    }
  }

  static double beta(double x, double y) {
    if (x <= 0 || y <= 0) return double.nan;
    final numerator = MathLabRepo.gamma(x) * MathLabRepo.gamma(y);
    final denominator = MathLabRepo.gamma(x + y);
    if (!numerator.isFinite || !denominator.isFinite || denominator == 0) {
      return double.nan;
    }

    return numerator / denominator;
  }

  static double gamma(double n) {
    const coefficients = [
      676.5203681218851,
      -1259.1392167224028,
      771.32342877765313,
      -176.61502916214059,
      12.507343278686905,
      -0.13857109526572012,
      9.9843695780195716e-6,
      1.5056327351493116e-7,
    ];
    if (n <= 0 && n == n.truncateToDouble()) {
      return double.nan;
    }
    if (n < 0.5) {
      final denominator = math.sin(math.pi * n) * gamma(1 - n);
      if (denominator == 0 || !denominator.isFinite) {
        return double.nan;
      }
      return math.pi / denominator;
    }
    n -= 1;
    var x = 0.99999999999980993;
    for (var i = 0; i < coefficients.length; i++) {
      x += coefficients[i] / (n + i + 1);
    }
    final t = n + coefficients.length - 0.5;
    return math.sqrt(2 * math.pi) *
        math.pow(t, n + 0.5).toDouble() *
        math.exp(-t) *
        x;
  }
}
