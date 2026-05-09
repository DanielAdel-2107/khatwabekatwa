import 'doctor_model.dart';

class UserModel {
  final String id;
  final String fullName;
  final String email;
  final String role;
  final String? image;
  final DateTime createdAt;
  final PatientModel? patientData;
  final DoctorModel? doctorData;

  UserModel({
    required this.id,
    required this.fullName,
    required this.email,
    required this.role,
    this.image,
    required this.createdAt,
    this.patientData,
    this.doctorData,
  });

  factory UserModel.fromJson(Map<String, dynamic> json) {
    // Handling joined dynamic data which often comes as a List from Supabase
    final patients = json['patients'];
    final doctors = json['doctors'];

    Map<String, dynamic>? patientMap;
    if (patients is List && patients.isNotEmpty) {
      patientMap = patients.first;
    } else if (patients is Map<String, dynamic>) {
      patientMap = patients;
    }

    Map<String, dynamic>? doctorMap;
    if (doctors is List && doctors.isNotEmpty) {
      doctorMap = Map<String, dynamic>.from(doctors.first);
    } else if (doctors is Map<String, dynamic>) {
      doctorMap = Map<String, dynamic>.from(doctors);
    }

    // Inject user data into doctorMap so DoctorModel.fromJson works correctly
    if (doctorMap != null) {
      doctorMap['users'] = {
        'full_name': json['full_name'],
        'email': json['email'],
        'image': json['image'],
      };
    }

    final createdAtRaw = json['created_at'];
    DateTime createdAtFinal;
    if (createdAtRaw == null) {
      createdAtFinal = DateTime.now();
    } else if (createdAtRaw is DateTime) {
      createdAtFinal = createdAtRaw;
    } else {
      createdAtFinal = DateTime.parse(createdAtRaw.toString());
    }

    return UserModel(
      id: json['id']?.toString() ?? '',
      fullName: json['full_name'] ?? 'No Name',
      email: json['email'] ?? '',
      role: json['role'] ?? 'patient',
      image: json['image'],
      createdAt: createdAtFinal,
      patientData: patientMap != null ? PatientModel.fromJson(patientMap) : null,
      doctorData: doctorMap != null ? DoctorModel.fromJson(doctorMap) : null,
    );
  }
}

class PatientModel {
  final String id;
  final int? age;
  final double? height;
  final double? weight;
  final String? sugarType;
  final String? diabetesType;
  final double? isf;
  final double? carbRatio;
  final double? targetSugar;
  final double? latitude;
  final double? longitude;

  PatientModel({
    required this.id,
    this.age,
    this.height,
    this.weight,
    this.sugarType,
    this.diabetesType,
    this.isf,
    this.carbRatio,
    this.targetSugar,
    this.latitude,
    this.longitude,
  });

  factory PatientModel.fromJson(Map<String, dynamic> json) {
    return PatientModel(
      id: json['id'] ?? '',
      age: json['age'],
      height: json['height']?.toDouble(),
      weight: json['weight']?.toDouble(),
      sugarType: json['sugar_type'],
      diabetesType: json['diabetes_type'],
      isf: json['isf']?.toDouble(),
      carbRatio: json['carb_ratio']?.toDouble(),
      targetSugar: json['target_sugar']?.toDouble(),
      latitude: json['latitude']?.toDouble(),
      longitude: json['longitude']?.toDouble(),
    );
  }
}
