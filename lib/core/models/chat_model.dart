
class ChatModel {
  final String id;
  final String patientId;
  final String doctorId;
  final String? lastMessage;
  final DateTime? lastMessageAt;
  final DateTime createdAt;
  final String? otherUserName; // Helper field for UI
  final String? otherUserImage; // Helper field for UI
  final String? otherUserZegoId; // Helper field for ZegoCloud

  const ChatModel({
    required this.id,
    required this.patientId,
    required this.doctorId,
    this.lastMessage,
    this.lastMessageAt,
    required this.createdAt,
    this.otherUserName,
    this.otherUserImage,
    this.otherUserZegoId,
  });

  factory ChatModel.fromJson(Map<String, dynamic> json, {String? currentUserId}) {
    // Helper to handle both List and Map responses from joins
    Map<String, dynamic>? getMap(dynamic data) {
      if (data is Map<String, dynamic>) return data;
      if (data is List && data.isNotEmpty) return data.first as Map<String, dynamic>;
      return null;
    }

    final doctorData = getMap(json['doctor']);
    final doctorUserData = getMap(doctorData?['users']);
    
    final patientData = getMap(json['patient']);
    final patientUserData = getMap(patientData?['users']);

    String? otherName;
    String? otherImg;
    String? otherZegoId;

    // Logic to determine other user based on who is logged in
    final patientIdStr = json['patient_id']?.toString();
    final doctorIdStr = json['doctor_id']?.toString();

    if (currentUserId != null) {
      if (currentUserId == patientIdStr) {
        // I am the patient, other is doctor
        otherName = doctorUserData?['full_name'];
        otherImg = doctorUserData?['image'];
        otherZegoId = doctorUserData?['zego_id']?.toString();
      } else {
        // I am the doctor (or anyone else), other is patient
        otherName = patientUserData?['full_name'];
        otherImg = patientUserData?['image'];
        otherZegoId = patientUserData?['zego_id']?.toString();
      }
    } else {
      // Fallback
      otherName = doctorUserData?['full_name'] ?? patientUserData?['full_name'];
      otherImg = doctorUserData?['image'] ?? patientUserData?['image'];
      otherZegoId = doctorUserData?['zego_id']?.toString() ?? patientUserData?['zego_id']?.toString();
    }

    return ChatModel(
      id: json['id']?.toString() ?? '',
      patientId: patientIdStr ?? '',
      doctorId: doctorIdStr ?? '',
      lastMessage: json['last_message'],
      lastMessageAt: json['last_message_at'] != null 
          ? DateTime.parse(json['last_message_at']) 
          : null,
      createdAt: json['created_at'] != null 
          ? DateTime.parse(json['created_at']) 
          : DateTime.now(),
      otherUserName: otherName,
      otherUserImage: otherImg,
      otherUserZegoId: otherZegoId,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'patient_id': patientId,
      'doctor_id': doctorId,
      'last_message': lastMessage,
      'last_message_at': lastMessageAt?.toIso8601String(),
    };
  }

  ChatModel copyWith({
    String? id,
    String? patientId,
    String? doctorId,
    String? lastMessage,
    DateTime? lastMessageAt,
    DateTime? createdAt,
    String? otherUserName,
    String? otherUserImage,
    String? otherUserZegoId,
  }) {
    return ChatModel(
      id: id ?? this.id,
      patientId: patientId ?? this.patientId,
      doctorId: doctorId ?? this.doctorId,
      lastMessage: lastMessage ?? this.lastMessage,
      lastMessageAt: lastMessageAt ?? this.lastMessageAt,
      createdAt: createdAt ?? this.createdAt,
      otherUserName: otherUserName ?? this.otherUserName,
      otherUserImage: otherUserImage ?? this.otherUserImage,
      otherUserZegoId: otherUserZegoId ?? this.otherUserZegoId,
    );
  }
}
