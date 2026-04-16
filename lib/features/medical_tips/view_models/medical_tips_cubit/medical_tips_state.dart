import 'package:khatwabekatwa/features/medical_tips/models/tip_model.dart';

abstract class MedicalTipsState {}

class MedicalTipsInitial extends MedicalTipsState {}

class MedicalTipsLoading extends MedicalTipsState {}

class MedicalTipsLoaded extends MedicalTipsState {
  final List<TipModel> tips;
  final String selectedCategory;
  MedicalTipsLoaded(this.tips, {this.selectedCategory = 'All'});
}

class MedicalTipsError extends MedicalTipsState {
  final String message;
  MedicalTipsError(this.message);
}
