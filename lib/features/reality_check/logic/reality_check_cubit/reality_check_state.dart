import 'dart:math';

import 'package:voltix/features/reality_check/data/models/product.dart';

class RealityCheckState {
  const RealityCheckState({
    required this.first,
    required this.second,
    required this.probabilityFirst,
  });

  final Product first;
  final Product second;
  final double probabilityFirst;
}

extension RealityCheckStateExtensions on RealityCheckState {
  String get verdict {
    final double lead = max(probabilityFirst, 1 - probabilityFirst);
    final String name = probabilityFirst >= 0.5 ? first.name : second.name;
    if (lead < 0.6) return "Too close to call";
    if (lead < 0.8) return "$name is probably better";
    if (lead < 0.95) return "$name is very likely better";
    return "$name is clearly better";
  }
}
