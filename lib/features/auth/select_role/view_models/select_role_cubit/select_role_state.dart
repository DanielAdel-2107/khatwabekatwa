part of 'select_role_cubit.dart';

enum UserRole { patient, doctor }

abstract class SelectRoleState {}

class SelectRoleInitial extends SelectRoleState {}

class SelectRoleSelected extends SelectRoleState {
  final UserRole role;
  SelectRoleSelected(this.role);
}
