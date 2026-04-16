enum SessionType { online, offline }

class DoctorSessionModel {
  final String id;
  final String time;
  final double price;
  final SessionType type;
  final bool isActive;

  DoctorSessionModel({
    required this.id,
    required this.time,
    required this.price,
    required this.type,
    this.isActive = true,
  });

  DoctorSessionModel copyWith({
    String? id,
    String? time,
    double? price,
    SessionType? type,
    bool? isActive,
  }) {
    return DoctorSessionModel(
      id: id ?? this.id,
      time: time ?? this.time,
      price: price ?? this.price,
      type: type ?? this.type,
      isActive: isActive ?? this.isActive,
    );
  }
}
