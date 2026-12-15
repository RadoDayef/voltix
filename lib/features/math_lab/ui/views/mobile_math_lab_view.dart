import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voltix/app/theming/app_colors.dart';
import 'package:voltix/core/extensions/context_extensions.dart';
import 'package:voltix/core/extensions/num_extensions.dart';
import 'package:voltix/core/shared/logic/tab_bar_cubit.dart';
import 'package:voltix/core/shared/widgets/mobile_app_bar_widget.dart';
import 'package:voltix/core/shared/widgets/tab_bar_widget.dart';
import 'package:voltix/features/home/data/models/category_model.dart';
import 'package:voltix/features/math_lab/ui/widgets/beta_tab_widget.dart';
import 'package:voltix/features/math_lab/ui/widgets/gamma_tab_widget.dart';

class MobileMathLabView extends StatelessWidget {
  final CategoryModel category;

  const MobileMathLabView(this.category, {super.key});

  @override
  Widget build(BuildContext context) {
    final TabBarCubit tabBarCubit = context.read<TabBarCubit>();
    return Scaffold(
      body: SafeArea(
        bottom: false,
        child: Padding(
          padding: .all(context.responsive(24)),
          child: Column(
            children: [
              MobileAppBarWidget(
                title: category.title,
                subTitle: category.subTitle,
                leading: BlocBuilder<TabBarCubit, int>(
                  builder: (context, index) {
                    return InkWell(
                      onTap: Navigator.of(context).pop,
                      child: Icon(
                        Icons.arrow_back_ios_new,
                        color: index == 0
                            ? AppColors.secondary
                            : AppColors.lime,
                      ),
                    );
                  },
                ),
                tabBar: BlocBuilder<TabBarCubit, int>(
                  builder: (context, index) {
                    return Row(
                      children: [
                        TabBarWidget(
                          "Γ - Gamma",
                          isSelected: index == 0,
                          onTap: () => tabBarCubit.changeTab(0),
                        ),
                        context.responsive(24).hGap,
                        TabBarWidget(
                          "β - Beta",
                          isSelected: index == 1,
                          accent: AppColors.lime,
                          onTap: () => tabBarCubit.changeTab(1),
                        ),
                      ],
                    );
                  },
                ),
              ),
              Expanded(
                child: SingleChildScrollView(
                  child: BlocBuilder<TabBarCubit, int>(
                    builder: (context, index) =>
                        index == 0 ? GammaTabWidget() : BetaTabWidget(),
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
