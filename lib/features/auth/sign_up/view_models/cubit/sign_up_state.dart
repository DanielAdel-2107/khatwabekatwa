import 'package:flutter/foundation.dart';

@immutable
sealed class SignUpState {}

final class SignUpInitial extends SignUpState {}

final class SignUpLoading extends SignUpState {}

final class SignUpSuccess extends SignUpState {
  final String role;
  SignUpSuccess({required this.role});
}

final class SignUpError extends SignUpState {
  final String message;
  SignUpError({required this.message});
}
