import 'package:khatwabekatwa/features/admin/analytics/models/analytics_snapshot_model.dart';

abstract class AnalyticsState {}

class AnalyticsInitial extends AnalyticsState {}

class AnalyticsLoading extends AnalyticsState {}

class AnalyticsLoaded extends AnalyticsState {
  final AnalyticsSnapshot snapshot;
  AnalyticsLoaded(this.snapshot);
}

class AnalyticsError extends AnalyticsState {
  final String message;
  AnalyticsError(this.message);
}
