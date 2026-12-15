import 'package:flutter/material.dart';
import 'package:voltix/core/responsive/responsive_layout.dart';
import 'package:voltix/features/failure/ui/failure_screen.dart';
import 'package:voltix/features/splash/ui/views/mobile_splash_view.dart';

class SplashScreen extends StatelessWidget {
  const SplashScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobile: MobileSplashView(),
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
