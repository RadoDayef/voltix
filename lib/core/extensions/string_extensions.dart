extension StringExtension on String {
  String get capitalize {
    if (trim().isEmpty) return this;
    final words = trim().split(RegExp(r'\s+'));
    return words.map((word) => "${word[0].toUpperCase()}${word.substring(1).toLowerCase()}").join(" ");
  }
}
