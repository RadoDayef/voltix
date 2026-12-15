import 'package:flutter/material.dart';
import 'package:voltix/core/extensions/context_extensions.dart';
import 'package:voltix/core/extensions/num_extensions.dart';
import 'package:voltix/core/shared/widgets/icon_card_widget.dart';

class CardWidget extends StatelessWidget {
  final String title;
  final Widget child;
  final IconData icon;
  final String? subtitle;
  final Widget? leading;
  final void Function()? onOpen;

  const CardWidget({
    this.onOpen,
    this.leading,
    this.subtitle,
    required this.icon,
    required this.title,
    required this.child,
    super.key,
  });

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);

    return Container(
      padding: .all(context.responsive(22)),
      decoration: BoxDecoration(
        color: theme.colorScheme.primary,
        borderRadius: .circular(context.responsive(16)),
        border: .all(color: theme.colorScheme.outline),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              IconCardWidget(icon),
              context.responsive(12).hGap,
              Expanded(
                child: Column(
                  crossAxisAlignment: .start,
                  children: [
                    Text(
                      title,
                      style: theme.textTheme.titleMedium!.copyWith(
                        fontWeight: .bold,
                      ),
                    ),
                    if (subtitle != null)
                      Text(subtitle!, style: theme.textTheme.bodySmall),
                  ],
                ),
              ),
              if (onOpen != null)
                IconButton(
                  onPressed: onOpen,
                  icon: Icon(Icons.open_in_new_rounded, size: 18),
                ),
              leading ?? 0.squareGap,
            ],
          ),
          context.responsive(24).vGap,
          child,
        ],
      ),
    );
  }
}
