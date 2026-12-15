import 'dart:math';
import 'dart:ui';

class Product {
  const Product(this.name, this.likes, this.dislikes, this.color);

  final String name;
  final Color color;
  final int likes;
  final int dislikes;
}

extension ProductExtensions on Product {
  int get votes => likes + dislikes;

  double get likesWithPrior => likes + 1;

  double get dislikesWithPrior => dislikes + 1;

  double get rawScore => votes == 0 ? 0 : likes / votes;

  double get estimate => likesWithPrior / (likesWithPrior + dislikesWithPrior);

  (double, double) get range {
    final double center = estimate;
    final double spread = sqrt(
      likesWithPrior *
          dislikesWithPrior /
          (pow(likesWithPrior + dislikesWithPrior, 2) *
              (likesWithPrior + dislikesWithPrior + 1)),
    );
    return (
      (center - 1.96 * spread).clamp(0.0, 1.0),
      (center + 1.96 * spread).clamp(0.0, 1.0),
    );
  }

  Product like() => Product(name, likes + 1, dislikes, color);

  Product dislike() => Product(name, likes, dislikes + 1, color);
}
