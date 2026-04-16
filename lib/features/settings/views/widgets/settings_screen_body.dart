import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/features/settings/view_models/settings_cubit/settings_cubit.dart';
import 'package:khatwabekatwa/features/settings/view_models/settings_cubit/settings_state.dart';
import 'package:khatwabekatwa/core/app_route/route_names.dart';
import 'package:khatwabekatwa/features/home/views/widgets/home_bottom_nav.dart';
import 'dart:ui';

class SettingsScreenBody extends StatelessWidget {
  const SettingsScreenBody({super.key});

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        // Premium Background
        Container(
          height: SizeConfig.height,
          width: SizeConfig.width,
          color: AppColors.background,
        ),
        
        // Animated Mesh Background (Minor version)
        Positioned(
          top: -100,
          right: -100,
          child: _buildBlurCircle(AppColors.primary.withOpacity(0.05), 300),
        ),
        Positioned(
          bottom: -50,
          left: -50,
          child: _buildBlurCircle(AppColors.accent.withOpacity(0.05), 250),
        ),

        SafeArea(
          child: Column(
            children: [
              _buildAppBar(context),
              Expanded(
                child: ListView(
                  padding: EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.05, vertical: 20),
                  physics: const BouncingScrollPhysics(),
                  children: [
                    _buildSectionHeader('Account & Security'),
                    _buildSettingsTile(
                      context,
                      title: 'Edit Profile',
                      subtitle: 'Change your personal info',
                      icon: Icons.person_outline_rounded,
                      color: AppColors.primary,
                      onTap: () => Navigator.pushNamed(context, RouteNames.profileScreen),
                    ),
                    
                    const SizedBox(height: 25),
                    _buildSectionHeader('Preferences'),
                    _buildDarkModeTile(context),
                    
                    const SizedBox(height: 25),
                    _buildSectionHeader('Support & About'),
                    _buildSettingsTile(
                      context,
                      title: 'Support Center',
                      subtitle: 'Get help and contact us',
                      icon: Icons.help_outline_rounded,
                      color: AppColors.secondary,
                      onTap: () {},
                    ),
                    _buildSettingsTile(
                      context,
                      title: 'Contact Us',
                      subtitle: 'Reach out to our team',
                      icon: Icons.mail_outline_rounded,
                      color: AppColors.warning,
                      onTap: () {},
                    ),
                    _buildSettingsTile(
                      context,
                      title: 'About App',
                      subtitle: 'Version 1.0.0',
                      icon: Icons.info_outline_rounded,
                      color: AppColors.info,
                      onTap: () {},
                    ),
                    
                    const SizedBox(height: 40),
                    _buildLogoutButton(context),
                    const SizedBox(height: 100),
                  ],
                ),
              ),
            ],
          ),
        ),
        
      ],
    );
  }

  Widget _buildBlurCircle(Color color, double size) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
      ),
      child: BackdropFilter(
        filter: ImageFilter.blur(sigmaX: 50, sigmaY: 50),
        child: Container(color: Colors.transparent),
      ),
    );
  }

  Widget _buildAppBar(BuildContext context) {
    bool canPop = Navigator.canPop(context);
    return Padding(
      padding: EdgeInsets.symmetric(horizontal: SizeConfig.width * 0.05, vertical: 10),
      child: Row(
        children: [
          if (canPop)
            IconButton(
              onPressed: () => Navigator.pop(context),
              icon: Container(
                padding: const EdgeInsets.all(8),
                decoration: BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.05),
                      blurRadius: 10,
                    )
                  ],
                ),
                child: const Icon(Icons.arrow_back_ios_new_rounded, size: 18, color: AppColors.textPrimary),
              ),
            ),
          if (canPop) const SizedBox(width: 15),
          Text(
            'Settings',
            style: AppTextStyles.title24BlackBold,
          ),
        ],
      ),
    );
  }

  Widget _buildSectionHeader(String title) {
    return Padding(
      padding: const EdgeInsets.only(left: 10, bottom: 15),
      child: Text(
        title,
        style: AppTextStyles.title14Grey.copyWith(
          letterSpacing: 1.2,
          fontWeight: FontWeight.bold,
          color: AppColors.textSecondary.withOpacity(0.6),
        ),
      ),
    ).animate().fade().slideX(begin: -0.1);
  }

  Widget _buildSettingsTile(BuildContext context, {
    required String title,
    required String subtitle,
    required IconData icon,
    required Color color,
    required VoidCallback onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 12),
      decoration: BoxDecoration(
        color: Colors.white,
        borderRadius: BorderRadius.circular(22),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.02),
            blurRadius: 20,
            offset: const Offset(0, 5),
          )
        ],
      ),
      child: ListTile(
        onTap: onTap,
        contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
        leading: Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: color.withOpacity(0.1),
            borderRadius: BorderRadius.circular(15),
          ),
          child: Icon(icon, color: color, size: 24),
        ),
        title: Text(title, style: AppTextStyles.title16Black87.copyWith(fontWeight: FontWeight.w700)),
        subtitle: Text(subtitle, style: AppTextStyles.title12Grey),
        trailing: const Icon(Icons.arrow_forward_ios_rounded, size: 14, color: AppColors.textLight),
      ),
    ).animate().fade(delay: 100.ms).slideX(begin: 0.1);
  }

  Widget _buildDarkModeTile(BuildContext context) {
    return BlocBuilder<SettingsCubit, SettingsState>(
      builder: (context, state) {
        bool isDisabled = state is! SettingsLoaded;
        bool isDark = state is SettingsLoaded ? state.isDarkMode : false;
        
        return Container(
          margin: const EdgeInsets.only(bottom: 12),
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(22),
            boxShadow: [
              BoxShadow(
                color: Colors.black.withOpacity(0.02),
                blurRadius: 20,
                offset: const Offset(0, 5),
              )
            ],
          ),
          child: ListTile(
            contentPadding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
            shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(22)),
            leading: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppColors.accent.withOpacity(0.1),
                borderRadius: BorderRadius.circular(15),
              ),
              child: const Icon(Icons.dark_mode_outlined, color: AppColors.accent, size: 24),
            ),
            title: Text('Dark Mode', style: AppTextStyles.title16Black87.copyWith(fontWeight: FontWeight.w700)),
            subtitle: Text('Enable night theme', style: AppTextStyles.title12Grey),
            trailing: Switch.adaptive(
              value: isDark,
              activeColor: AppColors.primary,
              onChanged: isDisabled ? null : (value) => context.read<SettingsCubit>().toggleDarkMode(value),
            ),
          ),
        );
      },
    ).animate().fade(delay: 150.ms).slideX(begin: 0.1);
  }

  Widget _buildLogoutButton(BuildContext context) {
    return InkWell(
      onTap: () => context.read<SettingsCubit>().logout(),
      borderRadius: BorderRadius.circular(25),
      child: Container(
        width: double.infinity,
        padding: const EdgeInsets.symmetric(vertical: 20),
        decoration: BoxDecoration(
          color: AppColors.error.withOpacity(0.05),
          borderRadius: BorderRadius.circular(25),
          border: Border.all(color: AppColors.error.withOpacity(0.1)),
        ),
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.logout_rounded, color: AppColors.error, size: 20),
            const SizedBox(width: 10),
            const Text(
              'Sign Out',
              style: TextStyle(
                color: AppColors.error,
                fontWeight: FontWeight.w900,
                fontSize: 16,
              ),
            ),
          ],
        ),
      ),
    ).animate().scale(delay: 400.ms);
  }
}
