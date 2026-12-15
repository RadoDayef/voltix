import 'package:flutter/material.dart';
import 'package:voltix/core/extensions/context_extensions.dart';
import 'package:voltix/core/responsive/breakpoints.dart';

class ResponsiveLayout extends StatelessWidget {
  final Widget mobile, tablet, desktop;

  const ResponsiveLayout({
    super.key,
    required this.mobile,
    required this.tablet,
    required this.desktop,
  });

  @override
  Widget build(BuildContext context) {
    if (context.screenWidth < Breakpoints.mobile) {
      return mobile;
    } else if (context.screenWidth < Breakpoints.tablet) {
      return tablet;
    } else {
      return desktop;
    }
  }
}
