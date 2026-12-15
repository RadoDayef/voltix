extension StringExtension on String {
  String get capitalize {
    if (trim().isEmpty) return this;
    final List<String> words = trim().split(RegExp(r'\s+'));
    final String word = words
        .map(
          (word) =>
              "${word[0].toUpperCase()}${word.substring(1).toLowerCase()}",
        )
        .join(" ");
    return word;
  }
}
