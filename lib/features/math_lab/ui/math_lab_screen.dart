import 'package:flutter/material.dart';
import 'package:voltix/core/responsive/responsive_layout.dart';
import 'package:voltix/features/failure/ui/failure_screen.dart';
import 'package:voltix/features/home/data/models/category_model.dart';
import 'package:voltix/features/math_lab/ui/views/mobile_math_lab_view.dart';

class MathLabScreen extends StatelessWidget {
  final CategoryModel category;

  const MathLabScreen(this.category, {super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobile: MobileMathLabView(category),
      tablet: FailureScreen(
        title: "Not Supported",
        message:
            "The screen you're trying to access doesn't support Tablet preview",
      ),
      desktop: FailureScreen(
        title: "Not Supported",
        message: "The screen you're trying to access doesn't support Desktop preview",
      ),
    );
  }
}
