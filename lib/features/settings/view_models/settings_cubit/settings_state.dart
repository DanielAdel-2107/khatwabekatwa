import 'package:flutter/foundation.dart';

@immutable
abstract class SettingsState {}

class SettingsInitial extends SettingsState {}

class SettingsLoading extends SettingsState {}

class SettingsLoaded extends SettingsState {
  final bool isDarkMode;
  SettingsLoaded({required this.isDarkMode});
}

class SettingsError extends SettingsState {
  final String message;
  SettingsError(this.message);
}

class SettingsLoggedOut extends SettingsState {}
