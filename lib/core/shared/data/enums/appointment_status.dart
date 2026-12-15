enum AppointmentStatus {
  noShow,
  scheduled,
  confirmed,
  completed,
  cancelled;

  static AppointmentStatus fromString(String value) {
    return AppointmentStatus.values.firstWhere((role) => role.name == value);
  }
}
