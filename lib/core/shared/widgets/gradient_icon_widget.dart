import 'package:flutter/material.dart';
import 'package:voltix/app/theming/app_colors.dart';

/// Paints an icon with the shared cyan -> lime brand gradient.
class GradientIconWidget extends StatelessWidget {
  final IconData icon;
  final double? size;

  const GradientIconWidget(this.icon, {this.size, super.key});

  @override
  Widget build(BuildContext context) {
    return ShaderMask(
      shaderCallback: (bounds) => AppColors.brandGradient.createShader(bounds),
      child: Icon(icon, color: Colors.white, size: size),
    );
  }
}
