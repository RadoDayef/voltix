import 'package:flutter/material.dart';
import 'package:voltix/app/theming/app_colors.dart';

class TitleWidget extends StatelessWidget {
  final String? title;
  final bool isFailure;
  final TextAlign align;
  final TextStyle? style;

  const TitleWidget({
    this.title,
    this.style,
    this.align = .center,
    this.isFailure = false,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    final Gradient gradient = isFailure
        ? LinearGradient(
            colors: [theme.colorScheme.onPrimary, theme.colorScheme.error],
          )
        : AppColors.brandGradient;

    return ShaderMask(
      shaderCallback: (bounds) => gradient.createShader(bounds),
      child: Text(
        title ?? "Voltix",
        maxLines: 1,
        textAlign: align,
        overflow: .ellipsis,
        style:
            (style ??
                    theme.textTheme.headlineMedium!.copyWith(
                      fontWeight: FontWeight.w700,
                    ))
                .copyWith(color: Colors.white),
      ),
    );
  }
}
