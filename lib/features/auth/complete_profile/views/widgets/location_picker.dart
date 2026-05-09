import 'package:flutter/material.dart';
import 'package:google_maps_flutter/google_maps_flutter.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';

class LocationPicker extends StatefulWidget {
  final LatLng? initialLocation;
  final Function(LatLng) onLocationSelected;
  final VoidCallback onCaptureCurrent;
  final bool isLoading;
  final String helpText;

  const LocationPicker({
    super.key,
    this.initialLocation,
    required this.onLocationSelected,
    required this.onCaptureCurrent,
    this.isLoading = false,
    this.helpText = "Tap on map to select location",
  });

  @override
  State<LocationPicker> createState() => _LocationPickerState();
}

class _LocationPickerState extends State<LocationPicker> {
  GoogleMapController? _mapController;
  Set<Marker> _markers = {};
  LatLng? _currentSelectedLocation;

  @override
  void initState() {
    super.initState();
    if (widget.initialLocation != null) {
      _currentSelectedLocation = widget.initialLocation;
      _updateMarker(widget.initialLocation!);
    }
  }

  @override
  void didUpdateWidget(LocationPicker oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialLocation != oldWidget.initialLocation &&
        widget.initialLocation != null) {
      _currentSelectedLocation = widget.initialLocation;
      _updateMarker(widget.initialLocation!);
      _animateToLocation(widget.initialLocation!);
    }
  }

  void _updateMarker(LatLng position) {
    setState(() {
      _markers = {
        Marker(
          markerId: const MarkerId('selected_location'),
          position: position,
          icon: BitmapDescriptor.defaultMarkerWithHue(BitmapDescriptor.hueCyan),
        ),
      };
    });
  }

  void _animateToLocation(LatLng position) {
    _mapController?.animateCamera(
      CameraUpdate.newCameraPosition(
        CameraPosition(target: position, zoom: 15),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      height: 300,
      width: double.infinity,
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: AppColors.primary.withOpacity(0.2)),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 10,
            offset: const Offset(0, 4),
          ),
        ],
      ),
      clipBehavior: Clip.antiAlias,
      child: Stack(
        children: [
          GoogleMap(
            initialCameraPosition: CameraPosition(
              target: widget.initialLocation ?? const LatLng(30.0444, 31.2357), // Default Cairo
              zoom: widget.initialLocation != null ? 15 : 10,
            ),
            onMapCreated: (controller) {
              _mapController = controller;
              if (widget.initialLocation != null) {
                _animateToLocation(widget.initialLocation!);
              }
            },
            onTap: (position) {
              _currentSelectedLocation = position;
              _updateMarker(position);
              widget.onLocationSelected(position);
            },
            markers: _markers,
            myLocationEnabled: true,
            myLocationButtonEnabled: false,
            zoomControlsEnabled: false,
            mapToolbarEnabled: false,
          ),
          
          // Capture Current Location Overlay
          Positioned(
            top: 12,
            right: 12,
            child: FloatingActionButton.small(
              onPressed: widget.onCaptureCurrent,
              backgroundColor: Colors.white,
              child: widget.isLoading
                  ? const SizedBox(
                      width: 20,
                      height: 20,
                      child: CircularProgressIndicator(strokeWidth: 2, color: AppColors.primary),
                    )
                  : const Icon(Icons.my_location, color: AppColors.primary),
            ),
          ),

          // Help Text
          if (_currentSelectedLocation == null)
            Center(
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Text(
                  widget.helpText,
                  style: AppTextStyles.title14BlackW600.copyWith(color: AppColors.primary),
                ),
              ),
            ),
          
          // Coordinate Display
          if (_currentSelectedLocation != null)
            Positioned(
              bottom: 12,
              left: 12,
              right: 12,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
                decoration: BoxDecoration(
                  color: Colors.white.withOpacity(0.9),
                  borderRadius: BorderRadius.circular(12),
                  border: Border.all(color: AppColors.primary.withOpacity(0.1)),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.location_on, color: AppColors.primary, size: 16),
                    const SizedBox(width: 8),
                    Expanded(
                      child: Text(
                        "${_currentSelectedLocation!.latitude.toStringAsFixed(5)}, ${_currentSelectedLocation!.longitude.toStringAsFixed(5)}",
                        style: AppTextStyles.title12Grey.copyWith(color: Colors.black87),
                      ),
                    ),
                  ],
                ),
              ),
            ),
        ],
      ),
    );
  }
}
