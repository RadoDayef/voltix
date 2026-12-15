import 'package:flutter/material.dart';
import 'package:flutter_math_fork/flutter_math.dart';
import 'package:voltix/app/theming/app_colors.dart';
import 'package:voltix/core/extensions/context_extensions.dart';

class FormulaTableWidget extends StatelessWidget {
  final List<List<String>> data;

  const FormulaTableWidget(this.data, {super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Table(
      defaultVerticalAlignment: .middle,
      columnWidths: {0: FlexColumnWidth(0.5), 1: FlexColumnWidth(1)},
      border: TableBorder.all(
        color: AppColors.border,
        borderRadius: .circular(context.responsive(12)),
      ),
      children: [
        TableRow(
          decoration: BoxDecoration(
            borderRadius: .vertical(top: .circular(context.responsive(12))),
            color: theme.colorScheme.surface.withValues(alpha: 0.7),
          ),
          children: [
            Padding(
              padding: .all(context.responsive(8)),
              child: Center(
                child: Text(
                  "Title",
                  style: theme.textTheme.titleSmall!.copyWith(
                    fontWeight: .bold,
                  ),
                ),
              ),
            ),
            Padding(
              padding: .all(context.responsive(8)),
              child: Center(
                child: Text(
                  "Formula",
                  style: theme.textTheme.titleSmall!.copyWith(
                    fontWeight: .bold,
                  ),
                ),
              ),
            ),
          ],
        ),
        ...data.map(
          (formula) => TableRow(
            children: [
              Padding(
                padding: .all(context.responsive(10)),
                child: Text(formula[0]),
              ),
              Padding(
                padding: .all(context.responsive(10)),
                child: Math.tex(
                  formula[1],
                  mathStyle: .text,
                  textStyle: theme.textTheme.titleSmall!.copyWith(
                    color: AppColors.textSecondary,
                    fontWeight: .bold,
                  ),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }
}
