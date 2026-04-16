class AdminStats {
  final int totalDoctors;
  final int totalPatients;
  final int totalArticles;
  final int pendingApprovals;

  AdminStats({
    required this.totalDoctors,
    required this.totalPatients,
    required this.totalArticles,
    required this.pendingApprovals,
  });
}

abstract class AdminDashboardState {}

class AdminDashboardInitial extends AdminDashboardState {}

class AdminDashboardLoading extends AdminDashboardState {}

class AdminDashboardLoaded extends AdminDashboardState {
  final AdminStats stats;
  AdminDashboardLoaded(this.stats);
}

class AdminDashboardError extends AdminDashboardState {
  final String message;
  AdminDashboardError(this.message);
}

class AdminDashboardLoggedOut extends AdminDashboardState {}
