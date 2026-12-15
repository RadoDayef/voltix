import 'package:flutter/material.dart';
import 'package:voltix/core/responsive/responsive_layout.dart';
import 'package:voltix/features/failure/ui/failure_screen.dart';
import 'package:voltix/features/home/ui/views/mobile_home_view.dart';

class HomeScreen extends StatelessWidget {
  const HomeScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobile: MobileHomeView(),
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
