import 'package:flutter/material.dart';
import 'package:voltix/core/extensions/context_extensions.dart';
import 'package:voltix/core/extensions/num_extensions.dart';

class MobileAppBarWidget extends StatelessWidget {
  final String title;
  final String? subTitle;
  final Widget? leading, trailing, tabBar;
  final Gradient? titleGradient;

  const MobileAppBarWidget({
    this.tabBar,
    this.leading,
    this.trailing,
    this.subTitle,
    this.titleGradient,
    required this.title,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Column(
      children: [
        Row(
          children: [
            leading ?? 0.squareGap,
            context.responsive(24).hGap,
            Expanded(
              child: Column(
                crossAxisAlignment: .start,
                children: [
                  if (titleGradient == null)
                    Text(title, style: theme.textTheme.titleMedium)
                  else
                    ShaderMask(
                      shaderCallback: (bounds) =>
                          titleGradient!.createShader(bounds),
                      child: Text(
                        title,
                        style: theme.textTheme.titleMedium!.copyWith(
                          color: Colors.white,
                        ),
                      ),
                    ),
                  subTitle == null ? 0.squareGap : context.responsive(4).vGap,
                  subTitle == null
                      ? 0.squareGap
                      : Text(
                          subTitle!,
                          maxLines: 1,
                          overflow: .ellipsis,
                          style: theme.textTheme.bodyMedium,
                        ),
                ],
              ),
            ),
            context.responsive(24).hGap,
            trailing ?? 0.squareGap,
          ],
        ),
        context.responsive(24).vGap,
        tabBar ?? 0.squareGap,
        if (tabBar != null) context.responsive(24).vGap,
      ],
    );
  }
}
