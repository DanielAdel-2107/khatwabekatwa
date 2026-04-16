import 'package:google_maps_flutter/google_maps_flutter.dart';

class DoctorModel {
  final String id;
  final String name;
  final String specialty;
  final String? image;
  final double rating;
  final int reviewCount;
  final double price;
  final double latitude;
  final double longitude;
  final String experience;
  final String bio;
  final String clinicAddress;
  final int patientsCount;
  final List<String> availableTimes;
  final String status;
  final bool approved;

  const DoctorModel({
    required this.id,
    required this.name,
    required this.specialty,
    this.image,
    required this.rating,
    this.reviewCount = 0,
    required this.price,
    required this.latitude,
    required this.longitude,
    this.experience = '5+ years',
    required this.bio,
    required this.clinicAddress,
    this.patientsCount = 0,
    this.availableTimes = const [],
    this.status = 'pending',
    this.approved = false,
  });

  LatLng get location => LatLng(latitude, longitude);

  factory DoctorModel.fromJson(Map<String, dynamic> json) {
    // Nested user data from JOIN with public.users
    final userData = json['users'] as Map<String, dynamic>?;

    double parseDouble(dynamic value) {
      if (value == null) return 0.0;
      if (value is num) return value.toDouble();
      return double.tryParse(value.toString()) ?? 0.0;
    }

    int parseInt(dynamic value) {
      if (value == null) return 0;
      if (value is num) return value.toInt();
      return int.tryParse(value.toString()) ?? 0;
    }

    final isApproved = json['approved'];
    bool finalApproved = false;
    if (isApproved is bool) {
      finalApproved = isApproved;
    } else if (isApproved is String) {
      finalApproved = isApproved.toLowerCase() == 'true';
    }

    final dbStatus = json['status'] ?? (finalApproved ? 'approved' : 'pending');

    return DoctorModel(
      id: json['id']?.toString() ?? '',
      name: userData?['full_name'] ?? 'Unknown Doctor',
      specialty: json['specialty'] ?? 'Specialist',
      clinicAddress: json['clinic_address'] ?? 'Clinic Address',
      rating: parseDouble(json['rating']),
      reviewCount: parseInt(json['review_count']),
      image: userData?['image'],
      price: parseDouble(json['price']),
      latitude: parseDouble(json['latitude']),
      longitude: parseDouble(json['longitude']),
      status: dbStatus,
      approved: finalApproved,
      experience: (json['years_of_experience'] ?? 5).toString(),
      bio: json['bio'] ?? 'Experienced specialist committed to patient care.',
      patientsCount: parseInt(json['patients_count']),
      availableTimes: (json['available_times'] as List?) != null && (json['available_times'] as List).isNotEmpty
          ? (json['available_times'] as List).map((e) => e.toString()).toList()
          : const [
              '09:00 AM',
              '10:00 AM',
              '11:00 AM',
              '12:00 PM',
              '01:00 PM',
              '02:00 PM',
              '03:00 PM',
              '04:00 PM',
              '05:00 PM'
            ],
    );
  }

  Map<String, dynamic> toMap() {
    return {
      'id': id,
      'specialty': specialty,
      'clinic_address': clinicAddress,
      'latitude': latitude,
      'longitude': longitude,
      'price': price,
      'rating': rating,
      'review_count': reviewCount,
      'status': status,
      'approved': approved,
      'years_of_experience': int.tryParse(experience) ?? 5,
      'bio': bio,
      'patients_count': patientsCount,
      'available_times': availableTimes,
    };
  }

  DoctorModel copyWith({
    String? id,
    String? name,
    String? specialty,
    String? image,
    double? rating,
    int? reviewCount,
    double? price,
    double? latitude,
    double? longitude,
    String? experience,
    String? bio,
    String? clinicAddress,
    int? patientsCount,
    List<String>? availableTimes,
    String? status,
    bool? approved,
  }) {
    return DoctorModel(
      id: id ?? this.id,
      name: name ?? this.name,
      specialty: specialty ?? this.specialty,
      image: image ?? this.image,
      rating: rating ?? this.rating,
      reviewCount: reviewCount ?? this.reviewCount,
      price: price ?? this.price,
      latitude: latitude ?? this.latitude,
      longitude: longitude ?? this.longitude,
      experience: experience ?? this.experience,
      bio: bio ?? this.bio,
      clinicAddress: clinicAddress ?? this.clinicAddress,
      patientsCount: patientsCount ?? this.patientsCount,
      availableTimes: availableTimes ?? this.availableTimes,
      status: status ?? this.status,
      approved: approved ?? this.approved,
    );
  }
}
