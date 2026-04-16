class SugarLogModel {
  final String id;
  final String userId;
  final double sugarLevel;
  final DateTime measuredAt;

  SugarLogModel({
    required this.id,
    required this.userId,
    required this.sugarLevel,
    required this.measuredAt,
  });

  factory SugarLogModel.fromJson(Map<String, dynamic> json) {
    return SugarLogModel(
      id: json['id'] as String,
      userId: json['user_id'] as String,
      sugarLevel: (json['sugar_level'] as num).toDouble(),
      measuredAt: DateTime.parse(json['measured_at'] as String),
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'user_id': userId,
      'sugar_level': sugarLevel,
      'measured_at': measuredAt.toIso8601String(),
    };
  }
}
