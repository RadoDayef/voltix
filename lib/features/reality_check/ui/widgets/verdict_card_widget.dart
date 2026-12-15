import 'dart:math';

import 'package:flutter/material.dart';
import 'package:voltix/app/theming/app_colors.dart';
import 'package:voltix/core/extensions/context_extensions.dart';
import 'package:voltix/core/extensions/num_extensions.dart';
import 'package:voltix/features/reality_check/data/models/product.dart';

class VerdictCardWidget extends StatelessWidget {
  const VerdictCardWidget({
    required this.first,
    required this.second,
    required this.probabilityFirst,
    required this.verdict,
    super.key,
  });

  final Product first;
  final Product second;
  final double probabilityFirst;
  final String verdict;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final int firstPercent = probabilityFirst.percentRounded;
    return Container(
      padding: .all(context.responsive(16)),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: .circular(context.responsive(20)),
      ),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text("VERDICT", style: theme.textTheme.labelSmall),
          4.vGap,
          Text(verdict, style: theme.textTheme.titleLarge),
          14.vGap,
          ClipRRect(
            borderRadius: .circular(context.responsive(10)),
            child: SizedBox(
              height: context.responsive(28),
              child: Row(
                children: [
                  Expanded(
                    flex: max(1, firstPercent),
                    child: Container(
                      color: first.color,
                      alignment: .center,
                      child: Text(
                        "A  ${probabilityFirst.toPercent()}",
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ),
                  Expanded(
                    flex: max(1, 100 - firstPercent),
                    child: Container(
                      color: second.color,
                      alignment: .center,
                      child: Text(
                        "B  ${100 - firstPercent}%",
                        style: theme.textTheme.labelLarge?.copyWith(
                          color: AppColors.primary,
                        ),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          context.responsive(8).vGap,
          Text(
            "Chance that each product is truly the better one",
            style: theme.textTheme.bodySmall,
          ),
        ],
      ),
    );
  }
}
