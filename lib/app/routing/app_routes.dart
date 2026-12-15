enum AppRoutes {
  splash("/"),
  home("/home"),
  about("/about"),
  mathLab("/mathLab"),
  settings("/settings"),
  deadlineCheck("/deadlineCheck"),
  realityCheck("/realityCheck");

  final String route;

  const AppRoutes(this.route);

  static AppRoutes? fromRoute(String? route) {
    for (AppRoutes value in AppRoutes.values) {
      if (value.route == route) return value;
    }
    return null;
  }
}
