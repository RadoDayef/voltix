import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:voltix/features/deadline_check/data/deadline_check_repo.dart';
import 'package:voltix/features/deadline_check/logic/deadline_check_cubit/deadline_check_cubit.dart';
import 'package:voltix/features/deadline_check/ui/views/mobile_deadline_check_view.dart';
import 'package:voltix/features/home/data/models/category_model.dart';

void main() {
  testWidgets('deadline check view renders inputs and results', (tester) async {
    tester.view.physicalSize = const Size(420, 1800);
    tester.view.devicePixelRatio = 1.0;
    addTearDown(tester.view.reset);

    final DeadlineCheckCubit cubit = DeadlineCheckCubit(const DeadlineCheckRepo());

    await tester.pumpWidget(
      MaterialApp(
        home: BlocProvider<DeadlineCheckCubit>.value(
          value: cubit,
          child: MobileDeadlineCheckView(
            CategoryModel(
              icon: Icons.timer_outlined,
              title: "Deadline Check",
              route: "/deadlineCheck",
              subTitle: "Will it finish before the clock runs out?",
              accent: Colors.green,
            ),
          ),
        ),
      ),
    );

    expect(find.text("Deadline Check"), findsOneWidget);
    expect(find.text("CHANCE ON TIME"), findsOneWidget);
    expect(find.text("Finish time"), findsOneWidget);
    expect(find.byType(Slider), findsNWidgets(3));
    expect(find.textContaining("71%"), findsWidgets);
    expect(tester.takeException(), isNull);
  });
}
