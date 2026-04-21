import 'package:flutter/material.dart';
import 'package:animate_do/animate_do.dart';
import 'package:khatwabekatwa/core/models/user_model.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/extensions/app_extensions.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:intl/intl.dart';

class PatientDetailsScreen extends StatelessWidget {
  final UserModel patient;
  const PatientDetailsScreen({super.key, required this.patient});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFFF8F9FB),
      body: CustomScrollView(
        physics: const BouncingScrollPhysics(),
        slivers: [
          _buildSliverAppBar(context),
          SliverPadding(
            padding: EdgeInsets.all(20.r),
            sliver: SliverList(
              delegate: SliverChildListDelegate([
                _buildSectionTitle('General Information'),
                SizedBox(height: 12.r),
                _buildHealthGrid(context),
                SizedBox(height: 24.r),
                _buildSectionTitle('Diabetes Metrics'),
                SizedBox(height: 12.r),
                _buildMetricsSection(),
                SizedBox(height: 24.r),
                _buildSectionTitle('Account Details'),
                SizedBox(height: 12.r),
                _buildAccountInfo(),
                SizedBox(height: 40.r),
              ]),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSliverAppBar(BuildContext context) {
    return SliverAppBar(
      expandedHeight: 220,
      pinned: true,
      elevation: 0,
      backgroundColor: AppColors.primary,
      leading: IconButton(
        icon: const Icon(Icons.arrow_back_ios_new_rounded, color: Colors.white, size: 20),
        onPressed: () => Navigator.pop(context),
      ),
      flexibleSpace: FlexibleSpaceBar(
        collapseMode: CollapseMode.parallax,
        background: Container(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              colors: [AppColors.primary, AppColors.primary.withOpacity(0.7)],
              begin: Alignment.topLeft,
              end: Alignment.bottomRight,
            ),
          ),
          child: SafeArea(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SizedBox(height: 16.r),
                Hero(
                  tag: 'patient-avatar-${patient.id}',
                  child: Container(
                    width: 72.r,
                    height: 72.r,
                    decoration: BoxDecoration(
                      color: Colors.white.withOpacity(0.2),
                      shape: BoxShape.circle,
                      border: Border.all(color: Colors.white.withOpacity(0.4), width: 2),
                    ),
                    child: ClipOval(
                      child: (patient.image != null && patient.image!.isNotEmpty)
                          ? Image.network(
                              patient.image!,
                              fit: BoxFit.cover,
                              errorBuilder: (context, error, stackTrace) =>
                                  const Icon(Icons.person_rounded, color: Colors.white, size: 36),
                              loadingBuilder: (context, child, loadingProgress) {
                                if (loadingProgress == null) return child;
                                return Center(
                                  child: CircularProgressIndicator(
                                    value: loadingProgress.expectedTotalBytes != null
                                        ? loadingProgress.cumulativeBytesLoaded /
                                            loadingProgress.expectedTotalBytes!
                                        : null,
                                    color: Colors.white,
                                    strokeWidth: 2,
                                  ),
                                );
                              },
                            )
                          : const Icon(Icons.person_rounded, color: Colors.white, size: 36),
                    ),
                  ),
                ),
                SizedBox(height: 10.r),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.r),
                  child: Text(
                    patient.fullName,
                    style: AppTextStyles.title22WhiteBold,
                    textAlign: TextAlign.center,
                    maxLines: 2,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                SizedBox(height: 4.r),
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: 20.r),
                  child: Text(
                    patient.email,
                    style: TextStyle(color: Colors.white70, fontSize: 13.sp),
                    textAlign: TextAlign.center,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildSectionTitle(String title) {
    return FadeInLeft(
      child: Text(
        title,
        style: AppTextStyles.title16BlackBold.copyWith(color: AppColors.primary),
      ),
    );
  }

  Widget _buildHealthGrid(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final itemWidth = (screenWidth - 40.r - 12.r) / 2;

    return FadeInUp(
      child: Wrap(
        spacing: 12.r,
        runSpacing: 12.r,
        children: [
          _buildInfoCard('Age', '${patient.patientData?.age ?? 'N/A'} yrs', Icons.cake_rounded, Colors.blue, itemWidth),
          _buildInfoCard('Weight', '${patient.patientData?.weight ?? 'N/A'} kg', Icons.monitor_weight_rounded, Colors.orange, itemWidth),
          _buildInfoCard('Height', '${patient.patientData?.height ?? 'N/A'} cm', Icons.height_rounded, Colors.green, itemWidth),
          _buildInfoCard('Diabetes Type', patient.patientData?.diabetesType ?? 'N/A', Icons.bloodtype_rounded, Colors.red, itemWidth),
        ],
      ),
    );
  }

  Widget _buildInfoCard(String label, String value, IconData icon, Color color, double width) {
    return Container(
      width: width,
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(14),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.04),
            blurRadius: 10,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            padding: EdgeInsets.all(7.r),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 18),
          ),
          SizedBox(height: 10.r),
          Text(
            label,
            style: TextStyle(fontSize: 11.sp, color: Colors.grey[600]),
          ),
          SizedBox(height: 2.r),
          Text(
            value,
            style: TextStyle(fontSize: 15.sp, fontWeight: FontWeight.bold, color: Colors.black87),
            overflow: TextOverflow.ellipsis,
            maxLines: 1,
          ),
        ],
      ),
    );
  }

  Widget _buildMetricsSection() {
    return FadeInUp(
      delay: const Duration(milliseconds: 100),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          children: [
            _buildMetricTile('Insulin Sensitivity', '${patient.patientData?.isf ?? 'N/A'} mg/dL', Icons.water_drop_rounded, Colors.purple, isFirst: true),
            _buildMetricTile('Carb Ratio (ICR)', '1:${patient.patientData?.carbRatio ?? 'N/A'} g', Icons.restaurant_rounded, Colors.orange),
            _buildMetricTile('Target Sugar', '${patient.patientData?.targetSugar ?? 'N/A'} mg/dL', Icons.track_changes_rounded, Colors.teal),
            _buildMetricTile('Sugar Type', patient.patientData?.sugarType ?? 'N/A', Icons.monitor_rounded, Colors.blue, isLast: true),
          ],
        ),
      ),
    );
  }

  Widget _buildMetricTile(String label, String value, IconData icon, Color color,
      {bool isFirst = false, bool isLast = false}) {
    return Container(
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        border: !isLast
            ? Border(bottom: BorderSide(color: Colors.grey[100]!, width: 1))
            : null,
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(7.r),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 17),
          ),
          SizedBox(width: 12.r),
          Expanded(
            child: Text(
              label,
              style: TextStyle(fontSize: 13.sp, color: Colors.grey[700]),
            ),
          ),
          Text(
            value,
            style: TextStyle(
              fontSize: 13.sp,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAccountInfo() {
    return FadeInUp(
      delay: const Duration(milliseconds: 150),
      child: Container(
        decoration: BoxDecoration(
          color: Colors.white,
          borderRadius: BorderRadius.circular(16),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.04),
              blurRadius: 10,
              offset: const Offset(0, 3),
            ),
          ],
        ),
        child: Column(
          children: [
            _buildAccountTile(
              Icons.badge_rounded,
              'Patient ID',
              patient.id,
              Colors.indigo,
              isFirst: true,
            ),
            _buildAccountTile(
              Icons.calendar_today_rounded,
              'Registered On',
              DateFormat('MMM dd, yyyy').format(patient.createdAt),
              Colors.teal,
            ),
            _buildAccountTile(
              Icons.verified_rounded,
              'Status',
              'Verified User',
              Colors.green,
              isLast: true,
              valueColor: Colors.green,
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildAccountTile(IconData icon, String label, String value, Color color,
      {bool isFirst = false, bool isLast = false, Color? valueColor}) {
    return Container(
      padding: EdgeInsets.all(14.r),
      decoration: BoxDecoration(
        border: !isLast
            ? Border(bottom: BorderSide(color: Colors.grey[100]!, width: 1))
            : null,
      ),
      child: Row(
        children: [
          Container(
            padding: EdgeInsets.all(7.r),
            decoration: BoxDecoration(
              color: color.withOpacity(0.1),
              borderRadius: BorderRadius.circular(8),
            ),
            child: Icon(icon, color: color, size: 17),
          ),
          SizedBox(width: 12.r),
          Text(
            label,
            style: TextStyle(fontSize: 13.sp, color: Colors.grey[700]),
          ),
          SizedBox(width: 8.r),
          Expanded(
            child: Text(
              value,
              style: TextStyle(
                fontSize: 13.sp,
                fontWeight: FontWeight.w600,
                color: valueColor ?? Colors.black87,
              ),
              textAlign: TextAlign.end,
              overflow: TextOverflow.ellipsis,
              maxLines: 1,
            ),
          ),
        ],
      ),
    );
  }
}
