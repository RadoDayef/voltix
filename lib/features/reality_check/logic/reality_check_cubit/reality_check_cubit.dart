import 'package:bloc/bloc.dart';
import 'package:voltix/app/theming/app_colors.dart';
import 'package:voltix/features/reality_check/data/models/product.dart';
import 'package:voltix/features/reality_check/data/reality_check_repo.dart';
import 'package:voltix/features/reality_check/logic/reality_check_cubit/reality_check_state.dart';

class RealityCheckCubit extends Cubit<RealityCheckState> {
  RealityCheckCubit(RealityCheckRepo repo)
    : _repo = repo,
      super(repo.stateFor(_first, _second));

  final RealityCheckRepo _repo;

  static final Product _first = Product("Product A", 0, 0, AppColors.secondary);
  static final Product _second = Product("Product B", 0, 0, AppColors.lime);

  void voteFirst({required bool like}) => _vote(first: true, like: like);

  void voteSecond({required bool like}) => _vote(first: false, like: like);

  void reset() => emit(_repo.stateFor(_first, _second));

  void _vote({required bool first, required bool like}) {
    final Product product = first ? state.first : state.second;
    final Product changed = like ? product.like() : product.dislike();
    emit(
      _repo.stateFor(
        first ? changed : state.first,
        first ? state.second : changed,
      ),
    );
  }
}

extension _RealityCheckRepoExtensions on RealityCheckRepo {
  RealityCheckState stateFor(Product first, Product second) {
    return RealityCheckState(
      first: first,
      second: second,
      probabilityFirst: probabilityFirstIsBetter(first, second),
    );
  }
}
