part of 'math_lab_beta_calculator_cubit.dart';

@freezed
class MathLabBetaCalculatorState with _$MathLabBetaCalculatorState {
  const factory MathLabBetaCalculatorState.initial() = _Initial;

  const factory MathLabBetaCalculatorState.loading() = _Loading;

  const factory MathLabBetaCalculatorState.success(double result) = _Success;

  const factory MathLabBetaCalculatorState.failure(String message) = _Failure;
}
