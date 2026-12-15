import 'package:flutter/cupertino.dart';
import 'package:voltix/core/responsive/breakpoints.dart';

extension ContextExtensions on BuildContext {
  MediaQueryData get mq => MediaQuery.of(this);

  void get unfocus => FocusScope.of(this).unfocus();

  double get screenWidth => MediaQuery.sizeOf(this).width;

  double get screenHeight => MediaQuery.sizeOf(this).height;

  double responsive(double size) {
    if (screenWidth < Breakpoints.mobile) {
      return size;
    } else if (screenWidth < Breakpoints.tablet) {
      return size * 1.25;
    } else {
      return size * 1.50;
    }
  }
}
