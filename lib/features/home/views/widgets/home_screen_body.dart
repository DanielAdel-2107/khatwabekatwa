import 'dart:math' as math;
import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/features/profile/models/user_profile_model.dart';
import 'package:khatwabekatwa/features/home/views/widgets/home_header.dart';
import 'package:khatwabekatwa/features/home/views/widgets/health_score_card.dart';
import 'package:khatwabekatwa/features/home/views/widgets/blood_sugar_summary_card.dart';
import 'package:khatwabekatwa/features/home/views/widgets/home_services_grid.dart';
import 'package:khatwabekatwa/features/home/views/widgets/home_ai_banner.dart';

class HomeScreenBody extends StatefulWidget {
  final UserProfileModel? user;

  const HomeScreenBody({super.key, this.user});

  @override
  State<HomeScreenBody> createState() => _HomeScreenBodyState();
}

class _HomeScreenBodyState extends State<HomeScreenBody> with SingleTickerProviderStateMixin {
  late AnimationController _bgAnimationController;

  @override
  void initState() {
    super.initState();
    _bgAnimationController = AnimationController(
      vsync: this,
      duration: const Duration(seconds: 12),
    )..repeat();
  }

  @override
  void dispose() {
    _bgAnimationController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        _buildAnimatedBackground(),
        SafeArea(
          bottom: false,
          child: CustomScrollView(
            physics: const BouncingScrollPhysics(),
            slivers: [
              SliverPadding(
                padding: EdgeInsets.symmetric(
                  horizontal: SizeConfig.width * 0.055,
                  vertical: SizeConfig.height * 0.02,
                ),
                sliver: SliverList(
                  delegate: SliverChildListDelegate([
                    HomeHeader(user: widget.user),
                    
                    SizedBox(height: SizeConfig.height * 0.035),
                    
                    const HealthScoreCard(),
                    
                    SizedBox(height: SizeConfig.height * 0.035),
                    
                    const BloodSugarSummaryCard(),
                    
                    SizedBox(height: SizeConfig.height * 0.035),
                    
                    const HomeServicesGrid(),

                    SizedBox(height: SizeConfig.height * 0.035),

                    const HomeAIBanner(),
                    
                    // Space for Floating Navbar
                    SizedBox(height: SizeConfig.height * 0.15),
                  ]),
                ),
              ),
            ],
          ),
        ),
      ],
    );
  }

  Widget _buildAnimatedBackground() {
    return AnimatedBuilder(
      animation: _bgAnimationController,
      builder: (context, child) {
        return Stack(
          children: [
            Positioned(
              top: -100 + (math.sin(_bgAnimationController.value * 2 * math.pi) * 60),
              right: -100 + (math.cos(_bgAnimationController.value * 2 * math.pi) * 60),
              child: _buildBlurCircle(AppColors.primary.withOpacity(0.15), 320),
            ),
            Positioned(
              bottom: 120 + (math.cos(_bgAnimationController.value * 2 * math.pi) * 50),
              left: -60 + (math.sin(_bgAnimationController.value * 2 * math.pi) * 50),
              child: _buildBlurCircle(const Color(0xFFC084FC).withOpacity(0.12), 280),
            ),
            Positioned(
              top: SizeConfig.height * 0.4 + (math.sin(_bgAnimationController.value * 2 * math.pi + 1) * 70),
              right: 120 + (math.cos(_bgAnimationController.value * 2 * math.pi + 1) * 70),
              child: _buildBlurCircle(const Color(0xFF60A5FA).withOpacity(0.1), 220),
            ),
          ],
        );
      },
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
        filter: ImageFilter.blur(sigmaX: 55, sigmaY: 55),
        child: Container(color: Colors.transparent),
      ),
    );
  }
}
