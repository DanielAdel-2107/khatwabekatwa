class UserProfileModel {
  final String name;
  final String email;
  final String image;
  final double height;
  final double weight;
  final int age;
  final double isf;
  final double carbRatio;
  final double targetSugar;
  final String diabetesType;

  const UserProfileModel({
    required this.name,
    required this.email,
    required this.image,
    required this.height,
    required this.weight,
    this.age = 0,
    this.isf = 50,
    this.carbRatio = 15,
    this.targetSugar = 100,
    this.diabetesType = '',
  });

  UserProfileModel copyWith({
    String? name,
    String? email,
    String? image,
    double? height,
    double? weight,
    int? age,
    double? isf,
    double? carbRatio,
    double? targetSugar,
    String? diabetesType,
  }) {
    return UserProfileModel(
      name: name ?? this.name,
      email: email ?? this.email,
      image: image ?? this.image,
      height: height ?? this.height,
      weight: weight ?? this.weight,
      age: age ?? this.age,
      isf: isf ?? this.isf,
      carbRatio: carbRatio ?? this.carbRatio,
      targetSugar: targetSugar ?? this.targetSugar,
      diabetesType: diabetesType ?? this.diabetesType,
    );
  }
}
