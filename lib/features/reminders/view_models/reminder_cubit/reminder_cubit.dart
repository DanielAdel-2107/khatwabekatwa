import 'dart:convert';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/core/cache/cache_helper.dart';
import 'package:khatwabekatwa/core/di/dependancy_injection.dart';
import 'package:khatwabekatwa/core/local_notifications/local_notifications_services.dart';
import 'package:khatwabekatwa/features/reminders/models/reminder_model.dart';
import 'package:khatwabekatwa/features/reminders/view_models/reminder_cubit/reminder_state.dart';

class ReminderCubit extends Cubit<ReminderState> {
  final CacheHelper _cacheHelper = getIt<CacheHelper>();
  static const String _reminderKey = 'user_reminders';

  ReminderCubit()
      : super(ReminderLoaded(const ReminderModel(
          insulinEnabled: false,
          insulinDose: '12 Units',
          insulinTime: '08:00 AM',
          sugarCheckEnabled: false,
          morningSugarTime: '07:00 AM',
          eveningSugarTime: '09:00 PM',
        )));

  // --- Persistence Logic ---

  void loadSettings() {
    final savedData = _cacheHelper.getDataString(key: _reminderKey);
    if (savedData != null) {
      try {
        final decoded = jsonDecode(savedData);
        emit(ReminderLoaded(ReminderModel.fromJson(decoded)));
      } catch (e) {
        // Fallback to default if error
      }
    }
  }

  Future<void> _saveSettings(ReminderModel model) async {
    await _cacheHelper.saveData(
      key: _reminderKey, 
      value: jsonEncode(model.toJson())
    );
  }

  // --- Insulin Reminders ---

  void toggleInsulin(bool value) {
    if (state is ReminderLoaded) {
      final current = (state as ReminderLoaded).reminder;
      final updated = current.copyWith(insulinEnabled: value);
      emit(ReminderLoaded(updated));
      _saveSettings(updated);
      
      if (value) {
        LocalNotificationsServices.showImmediateConfirmation(
          "Insulin Reminder Active 💉", 
          "Daily reminders scheduled for ${current.insulinTime}"
        );
        LocalNotificationsServices.scheduleInsulinReminder(
          current.insulinDose, 
          current.insulinTime
        );
      } else {
        LocalNotificationsServices.cancelNotification(
          LocalNotificationsServices.insulinNotificationId
        );
      }
    }
  }

  void updateInsulinTime(String time) {
    if (state is ReminderLoaded) {
      final current = (state as ReminderLoaded).reminder;
      final updated = current.copyWith(insulinTime: time);
      emit(ReminderLoaded(updated));
      _saveSettings(updated);
      
      if (updated.insulinEnabled) {
        LocalNotificationsServices.showImmediateConfirmation(
          "Reminder Updated", 
          "Your daily insulin notification is now set to $time"
        );
        LocalNotificationsServices.scheduleInsulinReminder(
          updated.insulinDose, 
          time
        );
      }
    }
  }

  void updateInsulinDose(String dose) {
    if (state is ReminderLoaded) {
      final current = (state as ReminderLoaded).reminder;
      final updated = current.copyWith(insulinDose: dose);
      emit(ReminderLoaded(updated));
      _saveSettings(updated);
      
      if (updated.insulinEnabled) {
        LocalNotificationsServices.scheduleInsulinReminder(
          dose, 
          updated.insulinTime
        );
      }
    }
  }

  // --- Sugar Check Reminders ---

  void toggleSugarCheck(bool value) {
    if (state is ReminderLoaded) {
      final current = (state as ReminderLoaded).reminder;
      final updated = current.copyWith(sugarCheckEnabled: value);
      emit(ReminderLoaded(updated));
      _saveSettings(updated);
      
      if (value) {
        LocalNotificationsServices.showImmediateConfirmation(
          "Sugar Check Active 🩸", 
          "Reminders scheduled daily at ${current.morningSugarTime} and ${current.eveningSugarTime}"
        );
        LocalNotificationsServices.scheduleSugarCheckReminders(
          current.morningSugarTime, 
          current.eveningSugarTime
        );
      } else {
        LocalNotificationsServices.cancelNotification(
          LocalNotificationsServices.morningSugarNotificationId
        );
        LocalNotificationsServices.cancelNotification(
          LocalNotificationsServices.eveningSugarNotificationId
        );
      }
    }
  }

  void updateMorningSugarTime(String time) {
    if (state is ReminderLoaded) {
      final current = (state as ReminderLoaded).reminder;
      final updated = current.copyWith(morningSugarTime: time);
      emit(ReminderLoaded(updated));
      _saveSettings(updated);
      
      if (updated.sugarCheckEnabled) {
        LocalNotificationsServices.showImmediateConfirmation(
          "Morning Update", 
          "Sugar check notification updated to $time"
        );
        LocalNotificationsServices.scheduleSugarCheckReminders(
          time, 
          updated.eveningSugarTime
        );
      }
    }
  }

  void updateEveningSugarTime(String time) {
    if (state is ReminderLoaded) {
      final current = (state as ReminderLoaded).reminder;
      final updated = current.copyWith(eveningSugarTime: time);
      emit(ReminderLoaded(updated));
      _saveSettings(updated);
      
      if (updated.sugarCheckEnabled) {
        LocalNotificationsServices.showImmediateConfirmation(
          "Evening Update", 
          "Sugar check notification updated to $time"
        );
        LocalNotificationsServices.scheduleSugarCheckReminders(
          updated.morningSugarTime, 
          time
        );
      }
    }
  }
}
