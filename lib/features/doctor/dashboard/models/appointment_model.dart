enum AppointmentStatus { pending, confirmed, completed, cancelled }

class AppointmentModel {
  final String id;
  final String patientId; // Added
  final String patientName;
  final String patientImage;
  final String patientEmail;
  final DateTime dateTime;
  final String type;
  final AppointmentStatus status;
  final String notes;
  final double pricePaid;

  AppointmentModel({
    required this.id,
    required this.patientId, // Added
    required this.patientName,
    required this.patientImage,
    required this.patientEmail,
    required this.dateTime,
    required this.type,
    required this.status,
    required this.notes,
    required this.pricePaid,
  });

  factory AppointmentModel.fromJson(Map<String, dynamic> json) {
    // Robust date and time parsing
    DateTime dateTime;
    try {
      final dateValue = json['appointment_date'];
      final timeValue = json['appointment_time'];
      
      if (dateValue == null) {
        dateTime = DateTime.now();
      } else {
        String dateStr = dateValue.toString().replaceAll(' ', 'T');
        dateTime = DateTime.tryParse(dateStr) ?? DateTime.now();
        
        if (timeValue != null && timeValue.toString().isNotEmpty) {
          final timeParts = timeValue.toString().split(':');
          if (timeParts.length >= 2) {
            dateTime = DateTime(
              dateTime.year,
              dateTime.month,
              dateTime.day,
              int.tryParse(timeParts[0]) ?? dateTime.hour,
              int.tryParse(timeParts[1]) ?? dateTime.minute,
              timeParts.length > 2 ? (int.tryParse(timeParts[2]) ?? 0) : 0,
            );
          }
        }
      }
    } catch (_) {
      dateTime = DateTime.now();
    }

    // Handle nested patient data from the JOIN with public.users
    final patientData = json['users'] as Map<String, dynamic>?;
    
    return AppointmentModel(
      id: json['id'] as String,
      patientId: json['patient_id'] as String? ?? '', // Added
      patientName: patientData?['full_name'] ?? 'Unknown Patient',
      patientImage: patientData?['image'] ?? 'https://i.pravatar.cc/150?u=unknown',
      patientEmail: patientData?['email'] ?? 'No email shared',
      dateTime: dateTime,
      type: json['consultation_type'] ?? 'Consultation',
      status: _mapStatus(json['status'] as String?),
      notes: json['notes'] ?? 'No special notes provided.',
      pricePaid: (json['price_paid'] ?? 0.0).toDouble(),
    );
  }

  static AppointmentStatus _mapStatus(String? status) {
    switch (status?.toLowerCase()) {
      case 'confirmed':
        return AppointmentStatus.confirmed;
      case 'completed':
        return AppointmentStatus.completed;
      case 'cancelled':
        return AppointmentStatus.cancelled;
      default:
        return AppointmentStatus.pending;
    }
  }

  bool get isToday {
    final now = DateTime.now();
    return dateTime.year == now.year &&
        dateTime.month == now.month &&
        dateTime.day == now.day;
  }
}
