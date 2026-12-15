enum GenderType {
  male,
  female;

  static GenderType fromString(String value) {
    return GenderType.values.firstWhere((role) => role.name == value);
  }
}
