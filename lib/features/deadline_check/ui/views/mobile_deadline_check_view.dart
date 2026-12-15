import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:voltix/app/theming/app_colors.dart';
import 'package:voltix/core/extensions/context_extensions.dart';
import 'package:voltix/core/extensions/num_extensions.dart';
import 'package:voltix/core/shared/widgets/gradient_icon_widget.dart';
import 'package:voltix/core/shared/widgets/mobile_app_bar_widget.dart';
import 'package:voltix/features/deadline_check/data/deadline_check_repo.dart';
import 'package:voltix/features/deadline_check/logic/deadline_check_cubit/deadline_check_cubit.dart';
import 'package:voltix/features/deadline_check/logic/deadline_check_cubit/deadline_check_state.dart';
import 'package:voltix/features/deadline_check/ui/widgets/deadline_curve_card.dart';
import 'package:voltix/features/deadline_check/ui/widgets/deadline_probability_card.dart';
import 'package:voltix/features/deadline_check/ui/widgets/deadline_slider_widget.dart';
import 'package:voltix/features/home/data/models/category_model.dart';

class MobileDeadlineCheckView extends StatelessWidget {
  final CategoryModel category;

  const MobileDeadlineCheckView(this.category, {super.key});

  @override
  Widget build(BuildContext context) {
    final DeadlineCheckCubit cubit = context.read<DeadlineCheckCubit>();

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
                child: BlocBuilder<DeadlineCheckCubit, DeadlineCheckState>(
                  builder: (context, state) {
                    return ListView(
                      children: [
                        _InputsCard(state: state, cubit: cubit),
                        context.responsive(12).vGap,
                        DeadlineProbabilityCard(state),
                        context.responsive(12).vGap,
                        DeadlineCurveCard(state),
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

class _InputsCard extends StatelessWidget {
  final DeadlineCheckState state;
  final DeadlineCheckCubit cubit;

  const _InputsCard({required this.state, required this.cubit});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: .all(context.responsive(16)),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: .circular(context.responsive(20)),
        border: .all(color: AppColors.secondary.withValues(alpha: 0.35)),
      ),
      child: Column(
        crossAxisAlignment: .start,
        children: [
          DeadlineSliderWidget(
            label: "Events (k)",
            value: _compact(state.shape),
            number: state.shape,
            min: DeadlineCheckRepo.minShape,
            max: DeadlineCheckRepo.maxShape,
            divisions: 22,
            accent: AppColors.secondary,
            onChanged: cubit.updateShape,
          ),
          DeadlineSliderWidget(
            label: "Rate (λ / h)",
            value: "${_number(state.rate, 1)}/h",
            number: state.rate,
            min: DeadlineCheckRepo.minRate,
            max: DeadlineCheckRepo.maxRate,
            divisions: 29,
            onChanged: cubit.updateRate,
          ),
          DeadlineSliderWidget(
            label: "Deadline",
            value: "${_number(state.deadline, 1)} h",
            number: state.deadline,
            min: DeadlineCheckRepo.minDeadline,
            max: DeadlineCheckRepo.maxDeadline,
            divisions: 59,
            accent: AppColors.secondary,
            onChanged: cubit.updateDeadline,
          ),
        ],
      ),
    );
  }

  static String _number(double value, int decimals) =>
      value.toStringAsFixed(decimals);

  static String _compact(double value) => value == value.roundToDouble()
      ? value.toStringAsFixed(0)
      : value.toStringAsFixed(1);
}
