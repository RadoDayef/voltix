import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:voltix/core/extensions/context_extensions.dart';
import 'package:voltix/core/extensions/num_extensions.dart';

class AvatarWidget extends StatelessWidget {
  final double size;
  final String image;

  const AvatarWidget(this.image, {this.size = 40, super.key});

  @override
  Widget build(BuildContext context) {
    final ThemeData theme = Theme.of(context);
    return Container(
      width: context.responsive(size),
      height: context.responsive(size),
      decoration: BoxDecoration(
        shape: .circle,
        border: .all(color: theme.colorScheme.secondary),
      ),
      child: ClipRRect(
        borderRadius: .circular(context.responsive(999)),
        child: CachedNetworkImage(
          imageUrl: image,
          placeholder: (_, _) =>
              Center(child: context.responsive(size * 0.25).loading),
          errorWidget: (_, _, _) => Icon(
            Icons.image_not_supported_rounded,
            color: theme.colorScheme.secondary,
            size: context.responsive(size * 0.5),
          ),
        ),
      ),
    );
  }
}
