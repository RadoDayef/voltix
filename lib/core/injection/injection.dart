import 'package:get_it/get_it.dart';
import 'package:voltix/core/shared/logic/tab_bar_cubit.dart';
import 'package:voltix/features/deadline_check/data/deadline_check_repo.dart';
import 'package:voltix/features/deadline_check/logic/deadline_check_cubit/deadline_check_cubit.dart';
import 'package:voltix/features/math_lab/data/math_lab_repo.dart';
import 'package:voltix/features/math_lab/logic/math_lab_beta_calculator_cubit/math_lab_beta_calculator_cubit.dart';
import 'package:voltix/features/math_lab/logic/math_lab_gamma_calculator_cubit/math_lab_gamma_calculator_cubit.dart';
import 'package:voltix/features/reality_check/data/reality_check_repo.dart';
import 'package:voltix/features/reality_check/logic/reality_check_cubit/reality_check_cubit.dart';
import 'package:voltix/features/splash/data/splash_repo.dart';
import 'package:voltix/features/splash/logic/splash_cubit.dart';

class Injection {
  const Injection._();

  static final GetIt getIt = GetIt.instance;

  static void setUp() {
    /// Repos
    getIt.registerLazySingleton<SplashRepo>(() => SplashRepo());
    getIt.registerLazySingleton<MathLabRepo>(() => MathLabRepo());
    getIt.registerLazySingleton<RealityCheckRepo>(
      () => const RealityCheckRepo(),
    );
    getIt.registerLazySingleton<DeadlineCheckRepo>(
      () => const DeadlineCheckRepo(),
    );

    /// Cubits
    getIt.registerFactory<TabBarCubit>(() => TabBarCubit());
    getIt.registerFactory<SplashCubit>(() => SplashCubit(getIt<SplashRepo>()));
    getIt.registerFactory<RealityCheckCubit>(
      () => RealityCheckCubit(getIt<RealityCheckRepo>()),
    );
    getIt.registerFactory<DeadlineCheckCubit>(
      () => DeadlineCheckCubit(getIt<DeadlineCheckRepo>()),
    );
    getIt.registerFactory<MathLabBetaCalculatorCubit>(
      () => MathLabBetaCalculatorCubit(getIt<MathLabRepo>()),
    );
    getIt.registerFactory<MathLabGammaCalculatorCubit>(
      () => MathLabGammaCalculatorCubit(getIt<MathLabRepo>()),
    );
  }
}
