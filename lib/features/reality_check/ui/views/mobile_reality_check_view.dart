import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voltix/core/extensions/context_extensions.dart';
import 'package:voltix/core/extensions/num_extensions.dart';
import 'package:voltix/core/shared/widgets/gradient_icon_widget.dart';
import 'package:voltix/core/shared/widgets/mobile_app_bar_widget.dart';
import 'package:voltix/features/home/data/models/category_model.dart';
import 'package:voltix/features/reality_check/logic/reality_check_cubit/reality_check_cubit.dart';
import 'package:voltix/features/reality_check/logic/reality_check_cubit/reality_check_state.dart';
import 'package:voltix/features/reality_check/ui/widgets/curve_card_widget.dart';
import 'package:voltix/features/reality_check/ui/widgets/product_card_widget.dart';
import 'package:voltix/features/reality_check/ui/widgets/verdict_card_widget.dart';

class MobileRealityCheckView extends StatelessWidget {
  final CategoryModel category;

  const MobileRealityCheckView(this.category, {super.key});

  @override
  Widget build(BuildContext context) {
    final RealityCheckCubit cubit = context.read<RealityCheckCubit>();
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
                leading: InkWell(
                  onTap: Navigator.of(context).pop,
                  child: GradientIconWidget(Icons.arrow_back_ios_new),
                ),
                trailing: IconButton(
                  tooltip: "Reset",
                  onPressed: cubit.reset,
                  icon: GradientIconWidget(Icons.restart_alt_rounded),
                ),
              ),
              Expanded(
                child: BlocBuilder<RealityCheckCubit, RealityCheckState>(
                  builder: (context, state) {
                    return ListView(
                      children: [
                        ProductCardWidget(
                          product: state.first,
                          onLike: () => cubit.voteFirst(like: true),
                          onDislike: () => cubit.voteFirst(like: false),
                        ),
                        context.responsive(12).vGap,
                        ProductCardWidget(
                          product: state.second,
                          onLike: () => cubit.voteSecond(like: true),
                          onDislike: () => cubit.voteSecond(like: false),
                        ),
                        context.responsive(12).vGap,
                        VerdictCardWidget(
                          first: state.first,
                          second: state.second,
                          probabilityFirst: state.probabilityFirst,
                          verdict: state.verdict,
                        ),
                        context.responsive(12).vGap,
                        CurveCardWidget(
                          first: state.first,
                          second: state.second,
                        ),
                      ],
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
