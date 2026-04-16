import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:khatwabekatwa/core/app_route/route_names.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/features/profile/view_models/profile_cubit/profile_cubit.dart';
import 'package:khatwabekatwa/features/profile/models/user_profile_model.dart';
import 'package:khatwabekatwa/features/profile/view_models/profile_cubit/profile_state.dart';
import 'dart:ui';

class ProfileScreen extends StatefulWidget {
  const ProfileScreen({super.key});

  @override
  State<ProfileScreen> createState() => _ProfileScreenState();
}

class _ProfileScreenState extends State<ProfileScreen> {
  final ScrollController _scrollController = ScrollController();
  double _headerOffset = 0.0;

  @override
  void initState() {
    super.initState();
    _scrollController.addListener(() {
      setState(() {
        _headerOffset = _scrollController.offset * 0.5;
      });
    });
  }

  @override
  void dispose() {
    _scrollController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => ProfileCubit()..fetchProfile(),
      child: BlocListener<ProfileCubit, ProfileState>(
        listener: (context, state) {
          if (state is ProfileLoggedOut) {
            Navigator.pushNamedAndRemoveUntil(
              context,
              RouteNames.signInScreen,
              (route) => false,
            );
          }
        },
        child: Builder(
          builder: (context) => Scaffold(
            backgroundColor: AppColors.background,
            body: BlocBuilder<ProfileCubit, ProfileState>(
              builder: (context, state) {
                if (state is ProfileLoaded || state is ProfileLoading) {
                  final user = state is ProfileLoaded
                      ? state.user
                      : (const UserProfileModel(
                          name: '',
                          email: '',
                          image: '',
                          height: 0.0,
                          weight: 0.0,
                        ));

                  if (state is ProfileLoading && user.name.isEmpty) {
                    return const Center(child: CircularProgressIndicator());
                  }

                  return Stack(
                    children: [
                      // Parallax Header Background
                      _buildParallaxHeader(user),

                      CustomScrollView(
                        controller: _scrollController,
                        physics: const BouncingScrollPhysics(),
                        slivers: [
                          SliverToBoxAdapter(
                            child: SizedBox(height: SizeConfig.height * 0.35),
                          ),
                          SliverPadding(
                            padding: EdgeInsets.symmetric(
                              horizontal: SizeConfig.width * 0.06,
                            ),
                            sliver: SliverList(
                              delegate: SliverChildListDelegate([
                                // WOW Factor: Glassmorphic Identity Card
                                _buildGlassIdentityCard(user),

                                SizedBox(height: SizeConfig.height * 0.04),

                                Text(
                                  'Health Statistics',
                                  style: AppTextStyles.title20BlackBold,
                                ),
                                SizedBox(height: SizeConfig.height * 0.02),
                                _buildHealthTiles(user),

                                SizedBox(height: SizeConfig.height * 0.04),

                                Text(
                                  'Quick Actions',
                                  style: AppTextStyles.title18BlackBold,
                                ),
                                SizedBox(height: SizeConfig.height * 0.02),
                                _buildMenuSection(context),

                                SizedBox(height: SizeConfig.height * 0.05),
                                _buildLogoutButton(context),
                                SizedBox(height: SizeConfig.height * 0.05),
                              ]),
                            ),
                          ),
                        ],
                      ),

                      // Top App Bar
                      Positioned(
                        top: 0,
                        left: 0,
                        right: 0,
                        child: _buildTopBar(context),
                      ),
                    ],
                  );
                } else if (state is ProfileError) {
                  return Center(
                    child: Text(
                      state.message,
                      style: AppTextStyles.title16BlackBold,
                    ),
                  );
                }
                return const Center(child: CircularProgressIndicator());
              },
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildParallaxHeader(UserProfileModel user) {
    return Container(
      height: SizeConfig.height * 0.45,
      width: double.infinity,
      decoration: const BoxDecoration(
        gradient: LinearGradient(
          colors: [AppColors.textPrimary, AppColors.primaryDark],
          begin: Alignment.topCenter,
          end: Alignment.bottomCenter,
        ),
      ),
      child: Transform.translate(
        offset: Offset(0, -_headerOffset),
        child: Opacity(
          opacity: (1 - (_headerOffset / (SizeConfig.height * 0.35))).clamp(
            0.0,
            1.0,
          ),
          child: Stack(
            children: [
              Positioned.fill(
                child: Image.network(
                  'https://www.transparenttextures.com/patterns/carbon-fibre.png',
                  repeat: ImageRepeat.repeat,
                  opacity: const AlwaysStoppedAnimation(0.05),
                ),
              ),
              Align(
                alignment: Alignment.center,
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Container(
                      padding: const EdgeInsets.all(4),
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        border: Border.all(color: Colors.white24, width: 2),
                      ),
                      child: CircleAvatar(
                        radius: 65,
                        backgroundColor: Colors.white10,
                        backgroundImage: (user.image.isNotEmpty && user.image.startsWith('http'))
                            ? NetworkImage(user.image)
                            : null,
                        child: (user.image.isEmpty || !user.image.startsWith('http'))
                            ? Container(
                                decoration: const BoxDecoration(
                                  shape: BoxShape.circle,
                                  gradient: LinearGradient(
                                    colors: [
                                      AppColors.primary,
                                      AppColors.accent,
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                  ),
                                ),
                                child: Center(
                                  child: Text(
                                    user.name.isNotEmpty ? user.name[0].toUpperCase() : 'U',
                                    style: const TextStyle(
                                      color: Colors.white,
                                      fontSize: 40,
                                      fontWeight: FontWeight.bold,
                                    ),
                                  ),
                                ),
                              )
                            : null,
                      ),
                    ).animate().scale(
                          duration: 600.ms,
                          curve: Curves.easeOutBack,
                        ),
                    const SizedBox(height: 15),
                    Text(user.name, style: AppTextStyles.title24WhiteBold),
                    Text(user.email, style: AppTextStyles.title14White70),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildTopBar(BuildContext context) {
    return BlocBuilder<ProfileCubit, ProfileState>(
      builder: (context, state) {
        final user = state is ProfileLoaded
            ? state.user
            : state is ProfileUpdateSuccess
                ? state.user
                : null;
        return ClipRRect(
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 10, sigmaY: 10),
            child: Container(
              color: Colors.white.withOpacity(0.05),
              padding: EdgeInsets.only(
                top: MediaQuery.of(context).padding.top + 10,
                bottom: 15,
                left: 20,
                right: 20,
              ),
              child: Row(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                children: [
                  IconButton(
                    icon: const Icon(
                      Icons.arrow_back_ios_new_rounded,
                      color: Colors.white,
                      size: 20,
                    ),
                    onPressed: () => Navigator.pop(context),
                  ),
                  Text(
                    'Medical Profile',
                    style: AppTextStyles.title18WhiteBold,
                  ),
                  IconButton(
                    icon: const Icon(
                      Icons.edit_outlined,
                      color: Colors.white,
                      size: 22,
                    ),
                    onPressed: user == null
                        ? null
                        : () {
                            Navigator.pushNamed(
                              context,
                              RouteNames.editProfileScreen,
                              arguments: user,
                            ).then(
                              (_) => context.read<ProfileCubit>().fetchProfile(),
                            );
                          },
                  ),
                ],
              ),
            ),
          ),
        );
      },
    );
  }

  Widget _buildGlassIdentityCard(UserProfileModel user) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(30),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
        child: Container(
          padding: const EdgeInsets.all(24),
          decoration: BoxDecoration(
            color: Colors.white.withOpacity(0.9),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: Colors.white.withOpacity(0.5)),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.05),
                blurRadius: 30,
                offset: const Offset(0, 10),
              ),
            ],
          ),
          child: Column(
            children: [
              Row(
                children: [
                  Container(
                    width: 60,
                    height: 60,
                    decoration: BoxDecoration(
                      color: AppColors.primary.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(15),
                    ),
                    child: const Icon(
                      Icons.qr_code_scanner_rounded,
                      color: AppColors.primary,
                      size: 30,
                    ),
                  ),
                  const SizedBox(width: 20),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          'Digital Health Pass',
                          style: AppTextStyles.title16Black87,
                        ),
                        const SizedBox(height: 4),
                        Text(
                          'ID: KH-8829-1029',
                          style: AppTextStyles.title12Grey,
                        ),
                      ],
                    ),
                  ),
                  Container(
                    padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 5),
                    decoration: BoxDecoration(
                      color: AppColors.success.withOpacity(0.1),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: const Text(
                      'VERIFIED',
                      style: TextStyle(
                        color: AppColors.success,
                        fontSize: 10,
                        fontWeight: FontWeight.w900,
                        letterSpacing: 0.5,
                      ),
                    ),
                  ),
                ],
              ),
              const Divider(height: 40, thickness: 0.5),
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _buildMiniStat('Blood', 'A+'),
                  _buildMiniStat(
                    'Diabetes',
                    user.diabetesType.isNotEmpty ? user.diabetesType : 'Type 2',
                  ),
                  _buildMiniStat(
                    'ISF',
                    user.isf > 0 ? '${user.isf.toInt()}' : '--',
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    ).animate().fade(delay: 200.ms).slideY(begin: 0.2);
  }

  Widget _buildMiniStat(String label, String value) {
    return Column(
      children: [
        Text(value, style: AppTextStyles.title16Black87),
        const SizedBox(height: 4),
        Text(
          label,
          style: AppTextStyles.title12Grey.copyWith(
            fontSize: 10,
            fontWeight: FontWeight.bold,
          ),
        ),
      ],
    );
  }

  Widget _buildHealthTiles(UserProfileModel user) {
    return GridView.count(
      shrinkWrap: true,
      physics: const NeverScrollableScrollPhysics(),
      crossAxisCount: 2,
      crossAxisSpacing: 15,
      mainAxisSpacing: 15,
      childAspectRatio: 1.1,
      children: [
        _buildMetricTile(
          'Current Height',
          user.height > 0 ? '${user.height}' : '--',
          'cm',
          Icons.height_rounded,
          AppColors.primary,
        ),
        _buildMetricTile(
          'Body Weight',
          user.weight > 0 ? '${user.weight}' : '--',
          'kg',
          Icons.monitor_weight_outlined,
          AppColors.warning,
        ),
        _buildMetricTile(
          'Target Sugar',
          user.targetSugar > 0 ? '${user.targetSugar.toInt()}' : '--',
          'mg/dL',
          Icons.track_changes_rounded,
          Colors.pinkAccent,
        ),
        _buildMetricTile(
          'Carb Ratio',
          user.carbRatio > 0 ? '${user.carbRatio.toInt()}' : '--',
          'g/u',
          Icons.local_dining_outlined,
          AppColors.accent,
        ),
      ],
    ).animate().fade(delay: 400.ms).slideY(begin: 0.1);
  }

  Widget _buildMetricTile(String label, String value, String unit, IconData icon, Color color) {
    return Container(
      padding: const EdgeInsets.all(20),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(28),
        boxShadow: [
          BoxShadow(
            color: color.withOpacity(0.06),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Icon(icon, color: color, size: 28),
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Row(
                crossAxisAlignment: CrossAxisAlignment.end,
                children: [
                  Text(value, style: AppTextStyles.title20BlackBold),
                  const SizedBox(width: 4),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 2),
                    child: Text(unit, style: AppTextStyles.title12Grey),
                  ),
                ],
              ),
              Text(
                label,
                style: const TextStyle(
                  fontSize: 11,
                  color: Colors.black45,
                  fontWeight: FontWeight.bold,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildMenuSection(BuildContext context) {
    return Column(
      children: [
        _buildInnovativeMenuItem(
          context,
          'Electronic Health Record',
          Icons.description_outlined,
          AppColors.info,
          () => Navigator.pushNamed(context, RouteNames.healthRecordScreen),
        ),
        _buildInnovativeMenuItem(
          context,
          'Sync Apple Health / Google Fit',
          Icons.sync_rounded,
          AppColors.error,
          () => Navigator.pushNamed(context, RouteNames.syncHealthScreen),
        ),
        _buildInnovativeMenuItem(
          context,
          'Privacy & Security',
          Icons.shield_outlined,
          AppColors.success,
          () => Navigator.pushNamed(context, RouteNames.privacySecurityScreen),
        ),
      ],
    ).animate().fade(delay: 600.ms);
  }

  Widget _buildInnovativeMenuItem(
      BuildContext context, String title, IconData icon, Color color, VoidCallback onTap) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        border: Border.all(color: Colors.grey[100]!),
      ),
      child: ListTile(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        leading: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(14),
          ),
          child: Icon(icon, color: color, size: 22),
        ),
        title: Text(
          title,
          style: AppTextStyles.title14BlackW600.copyWith(color: Colors.black87),
        ),
        trailing: const Icon(
          Icons.arrow_forward_ios_rounded,
          size: 14,
          color: Colors.grey,
        ),
        onTap: onTap,
      ),
    );
  }

  Widget _buildLogoutButton(BuildContext context) {
    return InkWell(
      onTap: () => context.read<ProfileCubit>().logout(),
      borderRadius: BorderRadius.circular(25),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: AppColors.error.withOpacity(0.08),
          borderRadius: BorderRadius.circular(25),
        ),
        child: const Center(
          child: Text(
            'Secure Logout',
            style: TextStyle(
              color: AppColors.error,
              fontWeight: FontWeight.w900,
              fontSize: 16,
            ),
          ),
        ),
      ),
    ).animate().fade(delay: 800.ms);
  }
}
