import 'package:bloc/bloc.dart';
import 'package:freezed_annotation/freezed_annotation.dart';
import 'package:voltix/core/network/api_result.dart';
import 'package:voltix/features/splash/data/splash_repo.dart';

part 'splash_cubit.freezed.dart';
part 'splash_state.dart';

class SplashCubit extends Cubit<SplashState> {
  final SplashRepo _repo;

  SplashCubit(this._repo) : super(SplashState.loading()) {
    getData();
  }

  void getData() async {
    emit(SplashState.loading());
    ApiResult<void> result = await _repo.getData();
    result.when(
      success: (_) => emit(SplashState.success()),
      failure: (message) => emit(SplashState.failure(message)),
    );
  }
}
