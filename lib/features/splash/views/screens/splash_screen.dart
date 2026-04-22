import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:khatwabekatwa/core/app_route/route_names.dart';
import 'package:khatwabekatwa/core/di/dependancy_injection.dart';
import 'package:khatwabekatwa/core/utils/assets/images/app_images.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'package:khatwabekatwa/core/cache/cache_helper.dart';
import 'package:khatwabekatwa/core/helpers/zego_services.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();
    _startSplashTransition();
  }

  Future<void> _startSplashTransition() async {
    await Future.delayed(const Duration(seconds: 3));
    if (!mounted) return;

    final cache = getIt<CacheHelper>();
    final supabase = getIt<SupabaseClient>();
    final isOnboardingViewed = cache.getData(key: 'isOnboardingViewed') ?? false;

    if (!isOnboardingViewed) {
      _navigateTo(RouteNames.onBoardingScreen);
      return;
    }

    final session = supabase.auth.currentSession;
    if (session != null) {
      try {
        final userId = session.user.id;
        final userDoc = await supabase
            .from('users')
            .select('role, full_name, zego_id')
            .eq('id', userId)
            .maybeSingle();

        if (userDoc == null) {
          // If profile is missing but session exists, sign out to be safe
          await supabase.auth.signOut();
          _navigateTo(RouteNames.signInScreen);
          return;
        }

        final String role = userDoc['role'];
        final zegoId = userDoc['zego_id'];
        final fullName = userDoc['full_name'];

        if (zegoId != null && fullName != null) {
          try {
            await ZegoServices.onUserLogin(
              userId: zegoId.toString(),
              userName: fullName.toString(),
            );
          } catch (e) {
            debugPrint('❌ SplashScreen: Zego initialization failed for user $zegoId: $e');
          }
        }

        if (role == 'admin') {
          _navigateTo(RouteNames.adminDashboardScreen);
          return;
        }

        final String profileTable = (role == 'doctor') ? 'doctors' : 'patients';

        final profileDoc = await supabase
            .from(profileTable)
            .select()
            .eq('id', userId)
            .maybeSingle();

        if (profileDoc == null) {
          _navigateTo(RouteNames.completeProfileScreen, arguments: role);
        } else {
          // Navigate to correct dashboard based on role
          if (role == 'doctor') {
            _navigateTo(RouteNames.doctorDashboardScreen);
          } else {
            _navigateTo(RouteNames.dashboardScreen);
          }
        }
      } catch (e) {
        // Fallback to login if something fails
        _navigateTo(RouteNames.signInScreen);
      }
    } else {
      _navigateTo(RouteNames.signInScreen);
    }
  }

  void _navigateTo(String routeName, {Object? arguments}) {
    if (mounted) {
      Navigator.pushReplacementNamed(context, routeName, arguments: arguments);
    }
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);

    // Dynamic Blobs
    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        alignment: Alignment.center,
        children: [
          // Background blobs for visual appeal
          Positioned(
                top: -SizeConfig.height * 0.1,
                right: -SizeConfig.width * 0.2,
                child: Container(
                  width: SizeConfig.width * 0.8,
                  height: SizeConfig.width * 0.8,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.primary.withOpacity(0.08),
                  ),
                ),
              )
              .animate()
              .fadeIn(duration: 1000.ms, curve: Curves.easeInQuad)
              .scale(delay: 200.ms),

          Positioned(
                bottom: -SizeConfig.height * 0.05,
                left: -SizeConfig.width * 0.1,
                child: Container(
                  width: SizeConfig.width * 0.6,
                  height: SizeConfig.width * 0.6,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    color: AppColors.secondary.withOpacity(0.08),
                  ),
                ),
              )
              .animate()
              .fadeIn(duration: 1200.ms, delay: 300.ms)
              .scale(curve: Curves.easeOutCubic),

          // Main Logo Content
          Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Logo Outline / App Graphic
                Container(
                      padding: EdgeInsets.all(SizeConfig.width * 0.05),
                      decoration: BoxDecoration(
                        color: Colors.white,
                        shape: BoxShape.circle,
                        boxShadow: [
                          BoxShadow(
                            color: AppColors.primary.withOpacity(0.15),
                            blurRadius: 40,
                            spreadRadius: 10,
                          ),
                        ],
                      ),
                      child: Image.asset(
                        AppImages.logoImage,
                        width: SizeConfig.width * 0.35,
                        height: SizeConfig.width * 0.35,
                        errorBuilder: (context, error, stackTrace) {
                          return Icon(
                            Icons.health_and_safety_rounded,
                            size: SizeConfig.width * 0.25,
                            color: AppColors.primary,
                          );
                        },
                      ),
                    )
                    .animate()
                    .scale(
                      duration: 1000.ms,
                      curve: Curves.elasticOut,
                    ) // Bouncy pop-in
                    .then(delay: 500.ms)
                    .shimmer(
                      duration: 1500.ms,
                      color: Colors.white30,
                    ) // Subtle shine effect
                    .shake(
                      hz: 2,
                      curve: Curves.easeInOutCubic,
                      duration: 2.seconds,
                    ), // Gentle float

                SizedBox(height: SizeConfig.height * 0.04),

                // App Title
                Row(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(
                          "Khatwa",
                          style: AppTextStyles.title32PrimaryColorBold.copyWith(
                            color: AppColors.primary,
                            letterSpacing: -0.5,
                          ),
                        )
                        .animate()
                        .fade(duration: 600.ms, delay: 600.ms)
                        .slideX(begin: -0.5),

                    Text(
                          "bekatwa",
                          style: AppTextStyles.title32PrimaryColorBold.copyWith(
                            color: AppColors.secondary,
                            letterSpacing: -0.5,
                          ),
                        )
                        .animate()
                        .fade(duration: 600.ms, delay: 800.ms)
                        .slideX(begin: 0.5),
                  ],
                ),

                SizedBox(height: SizeConfig.height * 0.015),

                // Slogan
                Text(
                      "Your Path to Better Health",
                      style: AppTextStyles.body15Secondary.copyWith(
                        letterSpacing: 0.5,
                      ),
                    )
                    .animate()
                    .fade(duration: 600.ms, delay: 1200.ms)
                    .slideY(begin: 0.5),
              ],
            ),
          ),

          // Loading Indicator at Bottom
          Positioned(
            bottom: SizeConfig.height * 0.08,
            child: const CircularProgressIndicator(
              valueColor: AlwaysStoppedAnimation<Color>(AppColors.primary),
              strokeWidth: 3,
            ).animate().fade(duration: 600.ms, delay: 1500.ms),
          ),
        ],
      ),
    );
  }
}
