enum UserRole {
  admin,
  doctor,
  patient,
  reception;

  static UserRole fromString(String value) {
    return UserRole.values.firstWhere((role) => role.name == value);
  }
}
