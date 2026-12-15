import 'package:flutter/material.dart';
import 'package:voltix/app/routing/app_routes.dart';
import 'package:voltix/app/theming/app_colors.dart';
import 'package:voltix/core/constants/app_constants.dart';
import 'package:voltix/core/constants/image_constants.dart';
import 'package:voltix/core/extensions/context_extensions.dart';
import 'package:voltix/core/extensions/num_extensions.dart';
import 'package:voltix/core/shared/widgets/mobile_app_bar_widget.dart';
import 'package:voltix/features/home/data/models/category_model.dart';
import 'package:voltix/features/home/ui/widgets/category_widget.dart';

class MobileHomeView extends StatelessWidget {
  const MobileHomeView({super.key});

  @override
  Widget build(BuildContext context) {
    List<CategoryModel> categories = [
      CategoryModel(
        icon: Icons.electric_bolt_outlined,
        title: "Reality Check",
        route: AppRoutes.realityCheck.route,
        subTitle: "Let the data decide",
        accent: AppColors.lime,
      ),
      CategoryModel(
        icon: Icons.timer_outlined,
        title: "Deadline Check",
        route: AppRoutes.deadlineCheck.route,
        subTitle: "Will it finish before the clock runs out?",
        accent: AppColors.lime,
      ),
      CategoryModel(
        icon: Icons.calculate_outlined,
        title: "Math Lab",
        route: AppRoutes.mathLab.route,
        subTitle: "Explore mathematics through visualization",
        accent: AppColors.secondary,
      ),
    ];

    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Padding(
          padding: .all(context.responsive(24)),
          child: Column(
            children: [
              MobileAppBarWidget(
                title: AppConstants.name,
                subTitle: AppConstants.slogan,
                titleGradient: AppColors.brandGradient,
                // trailing: GradientIconWidget(Icons.settings_outlined),
                leading: Container(
                  width: context.responsive(60),
                  height: context.responsive(60),
                  padding: .all(context.responsive(8)),
                  decoration: BoxDecoration(
                    borderRadius: .circular(context.responsive(12)),
                    border: .all(
                      color: AppColors.border,
                      width: context.responsive(2),
                    ),
                  ),
                  child: Image.asset(ImageConstants.logo),
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: Column(
                    children: [
                      Row(
                        children: [
                          CategoryWidget(categories[0]),
                          context.responsive(24).hGap,
                          CategoryWidget(categories[1]),
                        ],
                      ),
                      context.responsive(24).vGap,
                      Row(children: [CategoryWidget(categories[2])]),
                    ],
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
