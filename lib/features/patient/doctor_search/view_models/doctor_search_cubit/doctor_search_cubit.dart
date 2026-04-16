import 'dart:developer';

import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:khatwabekatwa/core/models/doctor_model.dart';
import 'package:khatwabekatwa/features/patient/doctor_search/view_models/doctor_search_cubit/doctor_search_state.dart';
import 'package:supabase_flutter/supabase_flutter.dart';

class DoctorSearchCubit extends Cubit<DoctorSearchState> {
  DoctorSearchCubit() : super(DoctorSearchInitial());

  final SupabaseClient _supabase = Supabase.instance.client;
  List<DoctorModel> _allDoctors = [];

  String _currentQuery = '';
  String? _selectedSpecialty;
  String? _selectedLocation;
  double? _minRating;

  void filterDoctors({
    String? query,
    String? specialty,
    String? location,
    double? minRating,
  }) {
    _currentQuery = query ?? _currentQuery;
    _selectedSpecialty = specialty ?? _selectedSpecialty;
    _selectedLocation = location ?? _selectedLocation;
    _minRating = minRating ?? _minRating;

    emit(DoctorSearchLoading());
    try {
      final filteredDoctors = _allDoctors.where((doctor) {
        final matchesQuery =
            _currentQuery.isEmpty ||
            doctor.name.toLowerCase().contains(_currentQuery.toLowerCase()) ||
            doctor.specialty.toLowerCase().contains(
              _currentQuery.toLowerCase(),
            );

        final matchesSpecialty =
            _selectedSpecialty == null ||
            _selectedSpecialty == 'All' ||
            doctor.specialty == _selectedSpecialty;

        final matchesLocation =
            _selectedLocation == null ||
            _selectedLocation == 'All' ||
            doctor.clinicAddress.toLowerCase().contains(
              _selectedLocation!.toLowerCase(),
            );

        final matchesRating =
            _minRating == null || doctor.rating >= _minRating!;

        return matchesQuery &&
            matchesSpecialty &&
            matchesLocation &&
            matchesRating;
      }).toList();

      emit(
        DoctorSearchSuccess(
          doctors: filteredDoctors,
          query: _currentQuery,
          specialty: _selectedSpecialty,
          location: _selectedLocation,
          minRating: _minRating,
        ),
      );
    } catch (e) {
      emit(DoctorSearchFailure('Failed to filter doctors'));
    }
  }

  Future<void> loadInitialDoctors() async {
    emit(DoctorSearchLoading());
    try {
      final response = await _supabase
          .from('doctors')
          .select('*, users(full_name, image)')
          .eq('approved', true);
      log(response.toString());
      _allDoctors = (response as List)
          .map((data) => DoctorModel.fromJson(data))
          .toList();

      filterDoctors(query: '');
    } catch (e) {
      emit(DoctorSearchFailure('Failed to load doctors: ${e.toString()}'));
    }
  }

  void resetFilters() {
    _currentQuery = '';
    _selectedSpecialty = null;
    _selectedLocation = null;
    _minRating = null;
    loadInitialDoctors();
  }
}
