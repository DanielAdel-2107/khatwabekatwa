import 'package:equatable/equatable.dart';
import 'package:khatwabekatwa/core/models/user_model.dart';

abstract class UserManagementState extends Equatable {
  const UserManagementState();
  @override
  List<Object?> get props => [];
}

class UserManagementInitial extends UserManagementState {}

class UserManagementLoading extends UserManagementState {}

class UserManagementLoaded extends UserManagementState {
  final List<UserModel> patients;
  final List<UserModel> filteredPatients;
  final String searchQuery;

  const UserManagementLoaded({
    required this.patients,
    required this.filteredPatients,
    this.searchQuery = '',
  });

  UserManagementLoaded copyWith({
    List<UserModel>? patients,
    List<UserModel>? filteredPatients,
    String? searchQuery,
  }) {
    return UserManagementLoaded(
      patients: patients ?? this.patients,
      filteredPatients: filteredPatients ?? this.filteredPatients,
      searchQuery: searchQuery ?? this.searchQuery,
    );
  }

  @override
  List<Object?> get props => [patients, filteredPatients, searchQuery];
}

class UserManagementActionLoading extends UserManagementState {}

class UserManagementSuccess extends UserManagementState {
  final String message;
  const UserManagementSuccess(this.message);
  @override
  List<Object?> get props => [message];
}

class UserManagementError extends UserManagementState {
  final String message;
  const UserManagementError(this.message);
  @override
  List<Object?> get props => [message];
}
