import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_math_fork/flutter_math.dart';
import 'package:voltix/app/theming/app_colors.dart';
import 'package:voltix/core/constants/app_constants.dart';
import 'package:voltix/core/extensions/context_extensions.dart';
import 'package:voltix/core/extensions/num_extensions.dart';
import 'package:voltix/core/shared/widgets/button_widget.dart';
import 'package:voltix/features/math_lab/logic/math_lab_gamma_calculator_cubit/math_lab_gamma_calculator_cubit.dart';
import 'package:voltix/features/math_lab/ui/widgets/definition_widget.dart';
import 'package:voltix/features/math_lab/ui/widgets/formula_table_widget.dart';
import 'package:voltix/features/math_lab/ui/widgets/gamma_graph_widget.dart';

class GammaTabWidget extends StatelessWidget {
  const GammaTabWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final MathLabGammaCalculatorCubit cubit = context
        .read<MathLabGammaCalculatorCubit>();
    final ThemeData theme = Theme.of(context);

    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          "Gamma Function (Γ)",
          style: theme.textTheme.titleLarge!.copyWith(fontWeight: .bold),
        ),
        8.vGap,
        Text(
          "The Gamma function extends the idea of factorial to non-integer and complex numbers.",
          textAlign: .justify,
        ),
        context.responsive(12).vGap,
        DefinitionWidget(r'\Gamma(n)=\int_0^\infty x^{n-1}e^{-x}\,dx'),
        FormulaTableWidget(AppConstants.gammaFormulas),
        Divider(height: context.responsive(50)),
        Text(
          "Calculator",
          style: theme.textTheme.titleLarge!.copyWith(
            fontWeight: FontWeight.bold,
          ),
        ),
        context.responsive(8).vGap,
        BlocBuilder<MathLabGammaCalculatorCubit, MathLabGammaCalculatorState>(
          builder: (context, state) {
            return Column(
              crossAxisAlignment: .start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: cubit.nController,
                        cursorColor: AppColors.textSecondary,
                        onTapOutside: (_) => FocusScope.of(context).unfocus(),
                        decoration: InputDecoration(hintText: "e.g. 5 or 2.5"),
                        keyboardType: .numberWithOptions(
                          decimal: true,
                          signed: true,
                        ),
                      ),
                    ),
                    context.responsive(24).hGap,
                    ButtonWidget(
                      onTap: cubit.reset,
                      child: Icon(Icons.refresh),
                    ),
                    context.responsive(24).hGap,
                    ButtonWidget(
                      onTap: cubit.calculate,
                      child: Icon(Icons.send),
                    ),
                  ],
                ),
                context.responsive(12).vGap,
                state.when(
                  initial: () => 0.squareGap,
                  loading: () => Center(child: context.responsive(24).loading),
                  failure: (message) => Center(
                    child: Text(
                      message,
                      style: TextStyle(color: theme.colorScheme.error),
                    ),
                  ),
                  success: (result) => Column(
                    crossAxisAlignment: .start,
                    children: [
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.all(context.responsive(16)),
                        decoration: BoxDecoration(
                          color: AppColors.surface,
                          borderRadius: .circular(16),
                          border: .all(
                            color: AppColors.secondary.withValues(alpha: 0.35),
                          ),
                        ),
                        child: Column(
                          children: [
                            Math.tex(
                              r'\Gamma(' + cubit.nController.text + r')',
                              mathStyle: .display,
                            ),
                            context.responsive(12).vGap,
                            Text(
                              result.toStringAsPrecision(4),
                              style: theme.textTheme.headlineMedium?.copyWith(
                                fontWeight: FontWeight.bold,
                              ),
                            ),
                          ],
                        ),
                      ),
                      context.responsive(12).vGap,
                      GammaGraphWidget(
                        state.whenOrNull(
                              success: (_) =>
                                  double.tryParse(cubit.nController.text),
                            ) ??
                            8.0,
                        state.whenOrNull(success: (result) => result) ?? 8.0,
                      ),
                    ],
                  ),
                ),
                context.responsive(24).vGap,
              ],
            );
          },
        ),
      ],
    );
  }
}
