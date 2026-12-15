enum ResultStatus {
  pending,
  approved,
  rejected;

  static ResultStatus fromString(String value) {
    return ResultStatus.values.firstWhere((role) => role.name == value);
  }
}
