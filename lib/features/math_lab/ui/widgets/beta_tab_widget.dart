import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_math_fork/flutter_math.dart';
import 'package:voltix/app/theming/app_colors.dart';
import 'package:voltix/core/constants/app_constants.dart';
import 'package:voltix/core/extensions/context_extensions.dart';
import 'package:voltix/core/extensions/num_extensions.dart';
import 'package:voltix/core/shared/widgets/button_widget.dart';
import 'package:voltix/features/math_lab/logic/math_lab_beta_calculator_cubit/math_lab_beta_calculator_cubit.dart';
import 'package:voltix/features/math_lab/ui/widgets/beta_graph_widget.dart';
import 'package:voltix/features/math_lab/ui/widgets/definition_widget.dart';
import 'package:voltix/features/math_lab/ui/widgets/formula_table_widget.dart';

class BetaTabWidget extends StatelessWidget {
  const BetaTabWidget({super.key});

  @override
  Widget build(BuildContext context) {
    final theme = Theme.of(context);
    final cubit = context.read<MathLabBetaCalculatorCubit>();

    return Column(
      crossAxisAlignment: .start,
      children: [
        Text(
          "Beta Function (β)",
          style: theme.textTheme.titleLarge!.copyWith(fontWeight: .bold),
        ),
        8.vGap,
        Text(
          "The Beta function is a special function related to Gamma, used in probability and statistics.",
          textAlign: .justify,
        ),
        context.responsive(12).vGap,
        ...AppConstants.betaDefinitions.map(
          (definition) => DefinitionWidget(definition),
        ),
        FormulaTableWidget(AppConstants.betaFormulas),
        Divider(height: context.responsive(50)),
        Text(
          "Calculator",
          style: theme.textTheme.titleLarge!.copyWith(fontWeight: .bold),
        ),
        context.responsive(8).vGap,
        BlocBuilder<MathLabBetaCalculatorCubit, MathLabBetaCalculatorState>(
          builder: (context, state) {
            return Column(
              crossAxisAlignment: .start,
              children: [
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: cubit.mController,
                        cursorColor: AppColors.textSecondary,
                        onTapOutside: (_) => FocusScope.of(context).unfocus(),
                        keyboardType: .numberWithOptions(
                          decimal: true,
                          signed: true,
                        ),
                        decoration: InputDecoration(hintText: "e.g. 5"),
                      ),
                    ),
                    context.responsive(24).hGap,
                    Expanded(
                      child: TextField(
                        controller: cubit.nController,
                        cursorColor: AppColors.textSecondary,
                        onTapOutside: (_) => FocusScope.of(context).unfocus(),
                        keyboardType: .numberWithOptions(
                          decimal: true,
                          signed: true,
                        ),
                        decoration: InputDecoration(hintText: "e.g. 5"),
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
                            color: AppColors.lime.withValues(alpha: 0.35),
                          ),
                        ),
                        child: Column(
                          children: [
                            Math.tex(
                              "${r'β('}${cubit.mController.text}, ${cubit.nController.text})",
                              mathStyle: .display,
                            ),
                            context.responsive(12).vGap,
                            Text(
                              result.toStringAsPrecision(4),
                              style: theme.textTheme.headlineMedium?.copyWith(
                                fontWeight: .bold,
                              ),
                              textAlign: .center,
                            ),
                          ],
                        ),
                      ),
                      context.responsive(12).vGap,
                      BetaGraphWidget(
                        double.tryParse(cubit.nController.text) ?? 8.0,
                        double.tryParse(cubit.mController.text) ?? 8.0,
                      ),
                    ],
                  ),
                ),
              ],
            );
          },
        ),
        24.vGap,
      ],
    );
  }
}
