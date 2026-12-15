import 'package:flutter/material.dart';
import 'package:voltix/app/theming/app_colors.dart';
import 'package:voltix/core/extensions/context_extensions.dart';
import 'package:voltix/core/extensions/num_extensions.dart';

class DeadlineSliderWidget extends StatelessWidget {
  final String label, value;
  final double number, min, max;
  final int divisions;
  final Color accent;
  final ValueChanged<double> onChanged;

  const DeadlineSliderWidget({
    required this.label,
    required this.value,
    required this.number,
    required this.min,
    required this.max,
    required this.divisions,
    required this.onChanged,
    this.accent = AppColors.lime,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Column(
      crossAxisAlignment: .start,
      children: [
        Row(
          children: [
            Expanded(child: Text(label, style: theme.textTheme.bodyMedium)),
            Container(
              padding: .symmetric(
                horizontal: context.responsive(10),
                vertical: context.responsive(4),
              ),
              decoration: BoxDecoration(
                color: accent.withValues(alpha: 0.12),
                borderRadius: .circular(8),
                border: .all(color: accent.withValues(alpha: 0.35)),
              ),
              child: Text(
                value,
                style: theme.textTheme.labelMedium?.copyWith(color: accent),
              ),
            ),
          ],
        ),
        SliderTheme(
          data: SliderThemeData(
            trackHeight: 4,
            activeTrackColor: accent,
            inactiveTrackColor: AppColors.surfaceVariant,
            thumbColor: accent,
            overlayColor: accent.withValues(alpha: 0.12),
            thumbShape: const RoundSliderThumbShape(enabledThumbRadius: 8),
            overlayShape: const RoundSliderOverlayShape(overlayRadius: 16),
          ),
          child: Slider(
            value: number.clamp(min, max),
            min: min,
            max: max,
            divisions: divisions,
            onChanged: onChanged,
          ),
        ),
        8.vGap,
      ],
    );
  }
}
