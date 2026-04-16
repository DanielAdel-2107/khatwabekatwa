class AnalyticsSnapshot {
  // Requests (Appointments) stats
  final int totalRequests;
  final Map<String, int> requestStatusStats; // {'pending': 3, 'confirmed': 5, 'cancelled': 1}
  final Map<String, int> requestsByDate; // {'2026-04-01': 3, ...}

  // Patients stats
  final int totalPatients;
  final Map<String, int> patientsByDiabetesType; // {'Type 1': 10, 'Type 2': 25}

  // Doctors stats
  final int totalDoctors;
  final int pendingDoctors;
  final int approvedDoctors;
  final Map<String, int> specialtyDistribution; // {'Cardiology': 5, 'Dermatology': 3}

  AnalyticsSnapshot({
    required this.totalRequests,
    required this.requestStatusStats,
    required this.requestsByDate,
    required this.totalPatients,
    required this.patientsByDiabetesType,
    required this.totalDoctors,
    required this.pendingDoctors,
    required this.approvedDoctors,
    required this.specialtyDistribution,
  });

  factory AnalyticsSnapshot.initial() {
    return AnalyticsSnapshot(
      totalRequests: 0,
      requestStatusStats: {},
      requestsByDate: {},
      totalPatients: 0,
      patientsByDiabetesType: {},
      totalDoctors: 0,
      pendingDoctors: 0,
      approvedDoctors: 0,
      specialtyDistribution: {},
    );
  }
}
