import 'package:flutter_test/flutter_test.dart';
import 'package:voltix/features/deadline_check/data/deadline_check_repo.dart';
import 'package:voltix/features/deadline_check/logic/deadline_check_cubit/deadline_check_state.dart';

void main() {
  const DeadlineCheckRepo repo = DeadlineCheckRepo();

  test('gamma CDF matches closed form for shape 2', () {
    // P(2, z) = 1 - e^-z (1 + z), with z = rate * x.
    expect(DeadlineCheckRepo.gammaCdf(4, 2, 0.5), closeTo(1 - 3 * 0.1353352832366127, 1e-6));
  });

  test('gamma quantile inverts the CDF', () {
    final double q = DeadlineCheckRepo.gammaQuantile(0.8, 2, 0.5);
    expect(DeadlineCheckRepo.gammaCdf(q, 2, 0.5), closeTo(0.8, 1e-6));
  });

  test('state exposes expected time and percentages', () {
    final DeadlineCheckState state = repo.state(shape: 2, rate: 0.5, deadline: 4);
    expect(state.expected, closeTo(4, 1e-9));
    expect(state.probabilityPercent, 59);
    expect(state.status, DeadlineStatus.tight);
    expect(state.verdict, "Too close to call");
    expect(state.percentile80, greaterThan(state.expected));
    expect(state.percentile95, greaterThan(state.percentile80));
  });
}
