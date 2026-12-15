import 'package:bloc/bloc.dart';
import 'package:voltix/features/deadline_check/data/deadline_check_repo.dart';
import 'package:voltix/features/deadline_check/logic/deadline_check_cubit/deadline_check_state.dart';

class DeadlineCheckCubit extends Cubit<DeadlineCheckState> {
  DeadlineCheckCubit(DeadlineCheckRepo repo)
    : _repo = repo,
      super(repo.state(shape: 2, rate: 0.5, deadline: 5));

  final DeadlineCheckRepo _repo;

  void updateShape(double shape) => emit(
    _repo.state(shape: shape, rate: state.rate, deadline: state.deadline),
  );

  void updateRate(double rate) => emit(
    _repo.state(shape: state.shape, rate: rate, deadline: state.deadline),
  );

  void updateDeadline(double deadline) => emit(
    _repo.state(shape: state.shape, rate: state.rate, deadline: deadline),
  );

  void reset() => emit(_repo.state(shape: 2, rate: 0.5, deadline: 5));
}
