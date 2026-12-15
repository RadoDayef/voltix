import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voltix/app/routing/app_routes.dart';
import 'package:voltix/app/theming/app_colors.dart';
import 'package:voltix/core/constants/app_constants.dart';
import 'package:voltix/core/constants/image_constants.dart';
import 'package:voltix/core/extensions/context_extensions.dart';
import 'package:voltix/core/extensions/num_extensions.dart';
import 'package:voltix/features/splash/logic/splash_cubit.dart';

class MobileSplashView extends StatelessWidget {
  const MobileSplashView({super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final SplashCubit cubit = context.read<SplashCubit>();

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Center(
          child: BlocListener<SplashCubit, SplashState>(
            listener: (context, state) {
              state.whenOrNull(
                failure: ((message) => cubit.getData()),
                success: () =>
                    Navigator.of(context).pushNamed(AppRoutes.home.route),
              );
            },
            child: Column(
              children: [
                Spacer(),
                Image.asset(
                  ImageConstants.logo,
                  width: context.responsive(context.screenWidth * 0.6),
                ),
                context.responsive(16).vGap,
                ShaderMask(
                  shaderCallback: (bounds) =>
                      AppColors.brandGradient.createShader(bounds),
                  child: Text(
                    AppConstants.name,
                    style: theme.textTheme.titleLarge!.copyWith(
                      letterSpacing: 4,
                      fontWeight: .bold,
                      color: Colors.white,
                    ),
                  ),
                ),
                context.responsive(16).vGap,
                Text(
                  AppConstants.slogan,
                  style: theme.textTheme.titleSmall!.copyWith(letterSpacing: 2),
                ),
                Spacer(),
                context.responsive(24).loading,
              ],
            ),
          ),
        ),
      ),
    );
  }
}
