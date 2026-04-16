abstract class SugarLogsState {}

class SugarLogsInitial extends SugarLogsState {}

class SugarLogsLoading extends SugarLogsState {}

class SugarLogsSuccess extends SugarLogsState {
  final double currentLevel;
  final bool isSaved;

  SugarLogsSuccess({required this.currentLevel, this.isSaved = false});
}

class SugarLogsError extends SugarLogsState {
  final String message;
  SugarLogsError(this.message);
}
