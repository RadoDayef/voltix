import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voltix/app/routing/app_routes.dart';
import 'package:voltix/core/injection/injection.dart';
import 'package:voltix/core/shared/logic/tab_bar_cubit.dart';
import 'package:voltix/features/deadline_check/logic/deadline_check_cubit/deadline_check_cubit.dart';
import 'package:voltix/features/deadline_check/ui/deadline_check_screen.dart';
import 'package:voltix/features/failure/ui/failure_screen.dart';
import 'package:voltix/features/home/data/models/category_model.dart';
import 'package:voltix/features/home/ui/home_screen.dart';
import 'package:voltix/features/math_lab/logic/math_lab_beta_calculator_cubit/math_lab_beta_calculator_cubit.dart';
import 'package:voltix/features/math_lab/logic/math_lab_gamma_calculator_cubit/math_lab_gamma_calculator_cubit.dart';
import 'package:voltix/features/math_lab/ui/math_lab_screen.dart';
import 'package:voltix/features/reality_check/logic/reality_check_cubit/reality_check_cubit.dart';
import 'package:voltix/features/reality_check/ui/reality_check_screen.dart';
import 'package:voltix/features/splash/logic/splash_cubit.dart';
import 'package:voltix/features/splash/ui/splash_screen.dart';

class AppRouter {
  AppRouter._();

  static final AppRouter instance = AppRouter._();

  Route onGenerateRoute(RouteSettings settings) {
    switch (AppRoutes.fromRoute(settings.name)) {
      case AppRoutes.splash:
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => Injection.getIt<SplashCubit>(),
            child: SplashScreen(),
          ),
        );
      case AppRoutes.home:
        return MaterialPageRoute(builder: (context) => HomeScreen());
      case AppRoutes.mathLab:
        final CategoryModel category = settings.arguments as CategoryModel;
        return MaterialPageRoute(
          builder: (context) => MultiBlocProvider(
            providers: [
              BlocProvider(create: (context) => Injection.getIt<TabBarCubit>()),
              BlocProvider(
                create: (context) =>
                    Injection.getIt<MathLabBetaCalculatorCubit>(),
              ),
              BlocProvider(
                create: (context) =>
                    Injection.getIt<MathLabGammaCalculatorCubit>(),
              ),
            ],
            child: MathLabScreen(category),
          ),
        );
      case AppRoutes.realityCheck:
        final CategoryModel category = settings.arguments as CategoryModel;
        return MaterialPageRoute(
          builder: (context) => MultiBlocProvider(
            providers: [
              BlocProvider(create: (context) => Injection.getIt<TabBarCubit>()),
              BlocProvider(
                create: (context) => Injection.getIt<RealityCheckCubit>(),
              ),
            ],
            child: RealityCheckScreen(category),
          ),
        );
      case AppRoutes.deadlineCheck:
        final CategoryModel category = settings.arguments as CategoryModel;
        return MaterialPageRoute(
          builder: (context) => BlocProvider(
            create: (context) => Injection.getIt<DeadlineCheckCubit>(),
            child: DeadlineCheckScreen(category),
          ),
        );
      default:
        return MaterialPageRoute(
          builder: (context) => FailureScreen(
            title: "Screen Not Found",
            message: "The screen you tried to access doesn't exist",
          ),
        );
    }
  }
}
