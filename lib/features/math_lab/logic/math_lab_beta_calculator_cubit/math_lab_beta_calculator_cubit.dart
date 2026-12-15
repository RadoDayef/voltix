import 'package:bloc/bloc.dart';
import 'package:flutter/material.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:voltix/core/network/api_result.dart';
import 'package:voltix/features/math_lab/data/math_lab_repo.dart';

part 'math_lab_beta_calculator_cubit.freezed.dart';
part 'math_lab_beta_calculator_state.dart';

class MathLabBetaCalculatorCubit extends Cubit<MathLabBetaCalculatorState> {
  final MathLabRepo _repo;

  MathLabBetaCalculatorCubit(this._repo)
    : super(MathLabBetaCalculatorState.initial());
  final TextEditingController mController = TextEditingController();
  final TextEditingController nController = TextEditingController();

  void reset() {
    mController.clear();
    nController.clear();
    emit(const MathLabBetaCalculatorState.initial());
  }

  void calculate() async {
    emit(MathLabBetaCalculatorState.loading());
    ApiResult<double> result = await _repo.calculateBeta(
      mController.text,
      nController.text,
    );
    result.when(
      success: (data) => emit(MathLabBetaCalculatorState.success(data)),
      failure: (message) => emit(MathLabBetaCalculatorState.failure(message)),
    );
  }
}
