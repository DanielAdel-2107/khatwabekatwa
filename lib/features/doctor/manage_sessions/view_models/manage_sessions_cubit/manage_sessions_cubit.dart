import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/features/doctor/manage_sessions/models/doctor_session_model.dart';
import 'manage_sessions_state.dart';

class ManageSessionsCubit extends Cubit<ManageSessionsState> {
  ManageSessionsCubit() : super(ManageSessionsInitial());

  Future<void> loadSessions() async {
    emit(ManageSessionsLoading());

    // Simulating API call
    await Future.delayed(const Duration(seconds: 1));

    try {
      final mockSessions = [
        DoctorSessionModel(id: 's1', time: '09:00 AM', price: 200, type: SessionType.online),
        DoctorSessionModel(id: 's2', time: '11:00 AM', price: 200, type: SessionType.online, isActive: false),
        DoctorSessionModel(id: 's3', time: '02:00 PM', price: 250, type: SessionType.offline),
        DoctorSessionModel(id: 's4', time: '04:00 PM', price: 250, type: SessionType.offline),
      ];

      final online = mockSessions.where((s) => s.type == SessionType.online).toList();
      final offline = mockSessions.where((s) => s.type == SessionType.offline).toList();

      emit(ManageSessionsLoaded(
        onlineSessions: online,
        offlineSessions: offline,
      ));
    } catch (e) {
      emit(ManageSessionsError('Failed to load sessions: $e'));
    }
  }

  void changeTab(int index) {
    if (state is ManageSessionsLoaded) {
      emit((state as ManageSessionsLoaded).copyWith(selectedTabIndex: index));
    }
  }

  void toggleSessionStatus(String sessionId) {
    if (state is ManageSessionsLoaded) {
      final currentState = state as ManageSessionsLoaded;
      
      final updatedOnline = currentState.onlineSessions.map((s) {
        return s.id == sessionId ? s.copyWith(isActive: !s.isActive) : s;
      }).toList();
      
      final updatedOffline = currentState.offlineSessions.map((s) {
        return s.id == sessionId ? s.copyWith(isActive: !s.isActive) : s;
      }).toList();

      emit(currentState.copyWith(
        onlineSessions: updatedOnline,
        offlineSessions: updatedOffline,
      ));
    }
  }

  void addSession(String time, double price, SessionType type) {
    if (state is ManageSessionsLoaded) {
      final currentState = state as ManageSessionsLoaded;
      final newSession = DoctorSessionModel(
        id: DateTime.now().millisecondsSinceEpoch.toString(),
        time: time,
        price: price,
        type: type,
      );

      if (type == SessionType.online) {
        emit(currentState.copyWith(onlineSessions: [...currentState.onlineSessions, newSession]));
      } else {
        emit(currentState.copyWith(offlineSessions: [...currentState.offlineSessions, newSession]));
      }
    }
  }

  void deleteSession(String sessionId) {
    if (state is ManageSessionsLoaded) {
      final currentState = state as ManageSessionsLoaded;
      
      final updatedOnline = currentState.onlineSessions.where((s) => s.id != sessionId).toList();
      final updatedOffline = currentState.offlineSessions.where((s) => s.id != sessionId).toList();

      emit(currentState.copyWith(
        onlineSessions: updatedOnline,
        offlineSessions: updatedOffline,
      ));
    }
  }
}
