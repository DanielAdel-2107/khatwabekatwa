

abstract class SignInState {}

class SignInInitial extends SignInState {}

class SignInLoading extends SignInState {}

class SignInSuccess extends SignInState {
  final String role;
  SignInSuccess({required this.role});
}

class SignInIncompleteProfile extends SignInState {
  final String role;
  SignInIncompleteProfile({required this.role});
}

class SignInPendingApproval extends SignInState {
  final String status;
  SignInPendingApproval({required this.status});
}

class SignInError extends SignInState {
  final String message;
  SignInError({required this.message});
}
