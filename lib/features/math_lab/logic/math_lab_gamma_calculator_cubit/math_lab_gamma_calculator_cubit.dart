import 'package:bloc/bloc.dart';
import 'package:flutter/cupertino.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:voltix/core/network/api_result.dart';
import 'package:voltix/features/math_lab/data/math_lab_repo.dart';

part 'math_lab_gamma_calculator_cubit.freezed.dart';
part 'math_lab_gamma_calculator_state.dart';

class MathLabGammaCalculatorCubit extends Cubit<MathLabGammaCalculatorState> {
  final MathLabRepo _repo;

  MathLabGammaCalculatorCubit(this._repo)
    : super(MathLabGammaCalculatorState.initial());

  final TextEditingController nController = TextEditingController();

  void reset() {
    nController.clear();
    emit(MathLabGammaCalculatorState.initial());
  }

  void calculate() async {
    emit(MathLabGammaCalculatorState.loading());
    ApiResult<double> result = await _repo.calculateGamma(nController.text);
    result.when(
      success: (data) => emit(MathLabGammaCalculatorState.success(data)),
      failure: (message) => emit(MathLabGammaCalculatorState.failure(message)),
    );
  }
}
