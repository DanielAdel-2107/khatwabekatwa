import 'dart:io';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:image_picker/image_picker.dart';
import 'package:khatwabekatwa/core/helper/location_helper.dart';
import 'package:khatwabekatwa/core/helpers/pick_image.dart';
import 'package:khatwabekatwa/core/network/supabase/storage/upload_file.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'complete_profile_state.dart';

class CompleteProfileCubit extends Cubit<CompleteProfileState> {
  final SupabaseClient _supabase = Supabase.instance.client;
  File? _licenseImage;
  File? _profileImage;

  CompleteProfileCubit() : super(CompleteProfileInitial());

  File? get licenseImage => _licenseImage;
  File? get profileImage => _profileImage;

  Future<void> pickProfileImage() async {
    final image = await pickImage(source: ImageSource.gallery);
    if (image != null) {
      _profileImage = image;
      emit(ProfileImagePicked(imagePath: image.path));
    }
  }

  Future<void> pickLicenseImage() async {
    final image = await pickImage(source: ImageSource.gallery);
    if (image != null) {
      _licenseImage = image;
      emit(LicenseImagePicked(imagePath: image.path));
    }
  }

  double? _latitude;
  double? _longitude;

  Future<void> captureLocation() async {
    try {
      emit(CompleteProfileLoading());
      final position = await LocationHelper.getCurrentLocation();
      _latitude = position.latitude;
      _longitude = position.longitude;
      emit(LocationCaptured(latitude: _latitude!, longitude: _longitude!));
    } catch (e) {
      emit(CompleteProfileError(message: e.toString()));
    }
  }

  double? get latitude => _latitude;
  double? get longitude => _longitude;

  void updateLocation(double lat, double lng) {
    _latitude = lat;
    _longitude = lng;
    emit(LocationSelected(latitude: lat, longitude: lng));
  }

  Future<void> savePatientProfile({
    required String? age,
    required String? height,
    required String? weight,
    required String? sugarType,
    required String? diabetesType,
    required String? isf,
    required String? carbRatio,
  }) async {
    try {
      if (age == null ||
          age.isEmpty ||
          height == null ||
          height.isEmpty ||
          weight == null ||
          weight.isEmpty ||
          sugarType == null ||
          diabetesType == null ||
          isf == null ||
          isf.isEmpty ||
          carbRatio == null ||
          carbRatio.isEmpty) {
        emit(
          CompleteProfileError(message: "Please fill in all health details"),
        );
        return;
      }

      if (_latitude == null || _longitude == null) {
        emit(
          CompleteProfileError(message: "Please capture your home location"),
        );
        return;
      }

      if (_profileImage == null) {
        emit(CompleteProfileError(message: "Please select your profile photo"));
        return;
      }

      emit(CompleteProfileLoading());
      final user = _supabase.auth.currentUser;
      if (user == null) throw Exception("User not logged in");

      // 1. Upload Profile Image
      final String? profileImageUrl = await uploadFileToSupabaseStorage(
        file: _profileImage!,
        bucketName: 'user_avatars',
      );

      if (profileImageUrl == null) {
        throw Exception("Failed to upload profile photo. Please try again.");
      }

      // 2. Update users table with image url
      await _supabase
          .from('users')
          .update({'image': profileImageUrl})
          .eq('id', user.id);

      // 3. Insert into patients table
      await _supabase.from('patients').insert({
        'id': user.id,
        'age': int.tryParse(age),
        'height': double.tryParse(height),
        'weight': double.tryParse(weight),
        'sugar_type': sugarType,
        'diabetes_type': diabetesType,
        'isf': double.tryParse(isf),
        'carb_ratio': double.tryParse(carbRatio),
        'latitude': _latitude,
        'longitude': _longitude,
      });

      emit(CompleteProfileSuccess());
    } catch (e) {
      emit(CompleteProfileError(message: e.toString()));
    }
  }

  Future<void> saveDoctorProfile({
    required String? specialty,
    required String? clinicAddress,
    required String? price,
  }) async {
    try {
      if (specialty == null || specialty.isEmpty) {
        emit(CompleteProfileError(message: "Please select your specialty"));
        return;
      }

      if (clinicAddress == null || clinicAddress.isEmpty) {
        emit(CompleteProfileError(message: "Please enter your clinic address"));
        return;
      }

      if (price == null || price.isEmpty) {
        emit(
          CompleteProfileError(message: "Please enter your consultation fee"),
        );
        return;
      }

      if (_latitude == null || _longitude == null) {
        emit(
          CompleteProfileError(message: "Please capture your clinic location"),
        );
        return;
      }

      if (_licenseImage == null) {
        emit(
          CompleteProfileError(
            message: "Please upload your medical license image",
          ),
        );
        return;
      }

      if (_profileImage == null) {
        emit(CompleteProfileError(message: "Please select your profile photo"));
        return;
      }

      emit(CompleteProfileLoading());
      final user = _supabase.auth.currentUser;
      if (user == null) throw Exception("User not logged in");

      // 1. Upload Profile Image
      final String? profileImageUrl = await uploadFileToSupabaseStorage(
        file: _profileImage!,
        bucketName: 'user_avatars',
      );

      if (profileImageUrl == null) {
        throw Exception("Failed to upload profile photo. Please try again.");
      }

      // 2. Update users table with image url
      await _supabase
          .from('users')
          .update({'image': profileImageUrl})
          .eq('id', user.id);

      // 3. Upload License Image
      final String? licenseUrl = await uploadFileToSupabaseStorage(
        file: _licenseImage!,
        bucketName: 'doctor_licenses',
      );

      if (licenseUrl == null) {
        throw Exception("Failed to upload license image. Please try again.");
      }

      // 2. Insert into doctors table
      await _supabase.from('doctors').insert({
        'id': user.id,
        'specialty': specialty,
        'clinic_address': clinicAddress,
        'latitude': _latitude,
        'longitude': _longitude,
        'price': double.tryParse(price) ?? 0,
        'approved': false, // Initially false until admin reviews
      });

      // 3. Insert into doctor_verifications table
      await _supabase.from('doctor_verifications').insert({
        'doctor_id': user.id,
        'license_url': licenseUrl,
        'status': 'pending',
      });

      emit(CompleteProfileSuccess());
    } catch (e) {
      emit(CompleteProfileError(message: e.toString()));
    }
  }
}
