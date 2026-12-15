part of 'math_lab_gamma_calculator_cubit.dart';

@freezed
class MathLabGammaCalculatorState with _$MathLabGammaCalculatorState {
  const factory MathLabGammaCalculatorState.initial() = _Initial;

  const factory MathLabGammaCalculatorState.loading() = _Loading;

  const factory MathLabGammaCalculatorState.success(double result) = _Success;

  const factory MathLabGammaCalculatorState.failure(String message) = _Failure;
}
