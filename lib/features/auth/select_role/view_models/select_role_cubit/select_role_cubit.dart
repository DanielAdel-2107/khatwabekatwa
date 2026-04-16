import 'package:flutter_bloc/flutter_bloc.dart';

part 'select_role_state.dart';

class SelectRoleCubit extends Cubit<SelectRoleState> {
  SelectRoleCubit() : super(SelectRoleInitial());

  UserRole? selectedRole;

  void selectRole(UserRole role) {
    selectedRole = role;
    emit(SelectRoleSelected(role));
  }
}
