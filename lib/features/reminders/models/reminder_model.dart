class ReminderModel {
  final bool insulinEnabled;
  final String insulinDose;
  final String insulinTime;
  final bool sugarCheckEnabled;
  final String morningSugarTime;
  final String eveningSugarTime;

  const ReminderModel({
    required this.insulinEnabled,
    required this.insulinDose,
    required this.insulinTime,
    required this.sugarCheckEnabled,
    required this.morningSugarTime,
    required this.eveningSugarTime,
  });

  Map<String, dynamic> toJson() {
    return {
      'insulinEnabled': insulinEnabled,
      'insulinDose': insulinDose,
      'insulinTime': insulinTime,
      'sugarCheckEnabled': sugarCheckEnabled,
      'morningSugarTime': morningSugarTime,
      'eveningSugarTime': eveningSugarTime,
    };
  }

  factory ReminderModel.fromJson(Map<String, dynamic> json) {
    return ReminderModel(
      insulinEnabled: json['insulinEnabled'] ?? false,
      insulinDose: json['insulinDose'] ?? '12 Units',
      insulinTime: json['insulinTime'] ?? '08:00 AM',
      sugarCheckEnabled: json['sugarCheckEnabled'] ?? false,
      morningSugarTime: json['morningSugarTime'] ?? '07:00 AM',
      eveningSugarTime: json['eveningSugarTime'] ?? '09:00 PM',
    );
  }

  ReminderModel copyWith({
    bool? insulinEnabled,
    String? insulinDose,
    String? insulinTime,
    bool? sugarCheckEnabled,
    String? morningSugarTime,
    String? eveningSugarTime,
  }) {
    return ReminderModel(
      insulinEnabled: insulinEnabled ?? this.insulinEnabled,
      insulinDose: insulinDose ?? this.insulinDose,
      insulinTime: insulinTime ?? this.insulinTime,
      sugarCheckEnabled: sugarCheckEnabled ?? this.sugarCheckEnabled,
      morningSugarTime: morningSugarTime ?? this.morningSugarTime,
      eveningSugarTime: eveningSugarTime ?? this.eveningSugarTime,
    );
  }
}
