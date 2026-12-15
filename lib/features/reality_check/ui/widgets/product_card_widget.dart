import 'dart:math';

import 'package:flutter/material.dart';
import 'package:voltix/app/theming/app_colors.dart';
import 'package:voltix/core/extensions/context_extensions.dart';
import 'package:voltix/core/extensions/num_extensions.dart';
import 'package:voltix/features/reality_check/data/models/product.dart';

class ProductCardWidget extends StatelessWidget {
  const ProductCardWidget({
    required this.product,
    required this.onLike,
    required this.onDislike,
    super.key,
  });

  final Product product;
  final VoidCallback onLike;
  final VoidCallback onDislike;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final (double low, double high) = product.range;
    return Container(
      padding: .all(context.responsive(16)),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: .circular(context.responsive(20)),
        border: .all(color: product.color.withValues(alpha: 0.35)),
      ),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Row(
            children: [
              CircleAvatar(
                radius: context.responsive(6),
                backgroundColor: product.color,
              ),
              context.responsive(8).hGap,
              Text(product.name, style: theme.textTheme.titleMedium),
              Spacer(),
              Text("${product.votes} votes", style: theme.textTheme.bodySmall),
            ],
          ),
          context.responsive(14).vGap,
          Row(
            children: [
              _Stat(label: "Raw score", value: product.rawScore.toPercent(1)),
              _Stat(
                label:
                    "Beta(${product.likesWithPrior.toInt()}, ${product.dislikesWithPrior.toInt()}) estimate",
                value: product.estimate.toPercent(1),
                color: product.color,
              ),
            ],
          ),
          context.responsive(14).vGap,
          LayoutBuilder(
            builder: (context, constraints) {
              final double width = constraints.maxWidth;
              return Stack(
                children: [
                  Container(
                    height: context.responsive(10),
                    decoration: BoxDecoration(
                      color: AppColors.surfaceVariant,
                      borderRadius: .circular(context.responsive(8)),
                    ),
                  ),
                  Positioned(
                    left: width * low,
                    width: max(6.0, width * (high - low)),
                    child: Container(
                      height: context.responsive(10),
                      decoration: BoxDecoration(
                        color: product.color,
                        borderRadius: .circular(context.responsive(8)),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
          context.responsive(6).vGap,
          Text(
            "True score is likely between ${low.toPercent()} and ${high.toPercent()}",
            style: theme.textTheme.bodySmall,
          ),
          context.responsive(12).vGap,
          Row(
            children: [
              Expanded(
                child: FilledButton.tonalIcon(
                  onPressed: onLike,
                  icon: Icon(
                    Icons.thumb_up_alt_rounded,
                    size: context.responsive(18),
                  ),
                  label: Text('Like  ${product.likes}'),
                ),
              ),
              context.responsive(10).hGap,
              Expanded(
                child: FilledButton.tonalIcon(
                  onPressed: onDislike,
                  icon: Icon(
                    Icons.thumb_down_alt_rounded,
                    size: context.responsive(18),
                  ),
                  label: Text('Dislike  ${product.dislikes}'),
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.label, required this.value, this.color});

  final String label;
  final String value;
  final Color? color;

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Expanded(
      child: Column(
        crossAxisAlignment: .start,
        children: [
          Text(
            value,
            style: theme.textTheme.headlineMedium?.copyWith(color: color),
          ),
          Text(label, style: theme.textTheme.bodySmall),
        ],
      ),
    );
  }
}
