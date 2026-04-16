import 'package:khatwabekatwa/features/reminders/models/reminder_model.dart';

abstract class ReminderState {}

class ReminderInitial extends ReminderState {}

class ReminderLoaded extends ReminderState {
  final ReminderModel reminder;
  ReminderLoaded(this.reminder);
}
