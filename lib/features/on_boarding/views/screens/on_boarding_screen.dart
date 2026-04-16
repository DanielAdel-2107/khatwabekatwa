import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:lottie/lottie.dart';
import 'package:smooth_page_indicator/smooth_page_indicator.dart';
import 'package:khatwabekatwa/core/utils/colors/app_colors.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';
import 'package:khatwabekatwa/core/utils/sizes/sized_config.dart';
import 'package:khatwabekatwa/core/app_route/route_names.dart';
import 'package:khatwabekatwa/core/utils/assets/lotties/app_lotties.dart';
import 'package:khatwabekatwa/core/cache/cache_helper.dart';
import 'package:khatwabekatwa/core/di/dependancy_injection.dart';

class OnBoardingModel {
  final String title;
  final String description;
  final String lottie;
  final Color color;

  OnBoardingModel({
    required this.title,
    required this.description,
    required this.lottie,
    required this.color,
  });
}

List<OnBoardingModel> onBoardingData = [
  OnBoardingModel(
    title: "Track Your Blood Sugar",
    description: "Easily monitor your blood sugar levels and keep a daily record to better manage your diabetes.",
    lottie: AppLotties.sugarTracking,
    color: AppColors.primary,
  ),
  OnBoardingModel(
    title: "Smart Insulin Calculator",
    description: "Calculate your insulin dose instantly based on your blood sugar level and carbohydrate intake.",
    lottie: AppLotties.insulinCalculator,
    color: AppColors.secondary,
  ),
  OnBoardingModel(
    title: "Connect With Doctors",
    description: "Find specialized doctors, book online consultations, and get professional medical advice anytime.",
    lottie: AppLotties.doctorConsultation,
    color: AppColors.accent,
  ),
  OnBoardingModel(
    title: "Smart Reminders",
    description: "Never miss your insulin dose or sugar check with personalized health reminders.",
    lottie: AppLotties.reminder,
    color: AppColors.warning,
  ),
  OnBoardingModel(
    title: "AI Health Assistant",
    description: "Ask questions and get instant insulin calculations and health guidance from the AI assistant.",
    lottie: AppLotties.aiAssistant,
    color: AppColors.error,
  ),
];

class OnBoardingScreen extends StatefulWidget {
  const OnBoardingScreen({super.key});

  @override
  State<OnBoardingScreen> createState() => _OnBoardingScreenState();
}

class _OnBoardingScreenState extends State<OnBoardingScreen> {
  final PageController _pageController = PageController();
  int _currentIndex = 0;

  @override
  void dispose() {
    _pageController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    SizeConfig.init(context);
    final currentColor = onBoardingData[_currentIndex].color;

    return Scaffold(
      backgroundColor: Colors.white,
      body: Stack(
        children: [
          // ================= BACKGROUND ANIMATED BLOBS =================
          AnimatedPositioned(
            duration: const Duration(milliseconds: 700),
            curve: Curves.easeInOut,
            top: _currentIndex % 2 == 0 ? -SizeConfig.height * 0.1 : -SizeConfig.height * 0.05,
            right: _currentIndex % 2 == 0 ? -SizeConfig.width * 0.2 : SizeConfig.width * 0.4,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 700),
              width: SizeConfig.width * 0.9,
              height: SizeConfig.width * 0.9,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: currentColor.withOpacity(0.12),
              ),
            ),
          ),
          AnimatedPositioned(
            duration: const Duration(milliseconds: 900),
            curve: Curves.easeInOut,
            top: SizeConfig.height * 0.35,
            left: _currentIndex % 2 == 0 ? -SizeConfig.width * 0.3 : SizeConfig.width * 0.1,
            child: AnimatedContainer(
              duration: const Duration(milliseconds: 900),
              width: SizeConfig.width * 0.7,
              height: SizeConfig.width * 0.7,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: currentColor.withOpacity(0.08),
              ),
            ),
          ),

          // ================= MAIN CONTENT =================
          SafeArea(
            child: Column(
              children: [
                // Skip Button Top Right
                Align(
                  alignment: Alignment.topRight,
                  child: Padding(
                    padding: EdgeInsets.symmetric(
                      horizontal: SizeConfig.width * 0.05,
                      vertical: SizeConfig.height * 0.01,
                    ),
                    child: TextButton(
                      // splashFactory: NoSplash.splashFactory,
                      onPressed: () {
                        getIt<CacheHelper>().saveData(key: 'isOnboardingViewed', value: true);
                        Navigator.pushReplacementNamed(context, RouteNames.signInScreen);
                      },
                      child: Text(
                        "Skip",
                        style: AppTextStyles.title16PrimaryColorW500.copyWith(
                          color: currentColor,
                          fontWeight: FontWeight.w600,
                        ),
                      ),
                    ),
                  ),
                ).animate().fade(duration: 500.ms).slideY(begin: -0.5, end: 0),
                
                // Page Content
                Expanded(
                  child: PageView.builder(
                    controller: _pageController,
                    physics: const BouncingScrollPhysics(),
                    itemCount: onBoardingData.length,
                    onPageChanged: (index) {
                      setState(() {
                        _currentIndex = index;
                      });
                    },
                    itemBuilder: (context, index) {
                      final data = onBoardingData[index];
                      return Column(
                        children: [
                          // Animation Section
                          SizedBox(
                            height: SizeConfig.height * 0.45,
                            width: double.infinity,
                            child: Center(
                              child: Padding(
                                padding: EdgeInsets.all(SizeConfig.width * 0.1),
                                child: Lottie.asset(
                                  data.lottie,
                                  fit: BoxFit.contain,
                                  errorBuilder: (context, error, stackTrace) {
                                    return Column(
                                      mainAxisAlignment: MainAxisAlignment.center,
                                      children: [
                                        Icon(
                                          Icons.image_not_supported_rounded,
                                          size: SizeConfig.width * 0.2,
                                          color: data.color.withOpacity(0.3),
                                        ),
                                        const SizedBox(height: 16),
                                        Text(
                                          "Animation pending",
                                          style: TextStyle(
                                            color: Colors.grey.shade400, 
                                            fontSize: 14,
                                          ),
                                        )
                                      ],
                                    );
                                  },
                                ),
                              ),
                            ).animate(key: ValueKey('lottie_$index'))
                             .scale(duration: 700.ms, curve: Curves.easeOutBack, begin: const Offset(0.8, 0.8))
                             .fadeIn(duration: 500.ms),
                          ),
                          
                          // Text Section
                          Expanded(
                            child: Padding(
                              padding: EdgeInsets.symmetric(
                                horizontal: SizeConfig.width * 0.1,
                              ),
                              child: Column(
                                children: [
                                  SizedBox(height: SizeConfig.height * 0.04),
                                  Text(
                                    data.title,
                                    textAlign: TextAlign.center,
                                    style: AppTextStyles.title28PrimaryBold.copyWith(
                                      color: data.color,
                                      height: 1.25,
                                    ),
                                  ).animate(key: ValueKey('title_$index'))
                                   .fade(duration: 600.ms, delay: 100.ms)
                                   .slideY(begin: 0.15, end: 0),
                                  
                                  SizedBox(height: SizeConfig.height * 0.025),
                                  
                                  Text(
                                    data.description,
                                    textAlign: TextAlign.center,
                                    style: AppTextStyles.body15Secondary.copyWith(
                                      height: 1.6,
                                      color: Colors.grey.shade600,
                                    ),
                                  ).animate(key: ValueKey('desc_$index'))
                                   .fade(duration: 600.ms, delay: 200.ms)
                                   .slideY(begin: 0.15, end: 0),
                                ],
                              ),
                            ),
                          ),
                        ],
                      );
                    },
                  ),
                ),
              ],
            ),
          ),
          
          // ================= BOTTOM CONTROLS =================
          Positioned(
            bottom: SizeConfig.height * 0.05,
            left: SizeConfig.width * 0.08,
            right: SizeConfig.width * 0.08,
            child: Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                // Indicators
                SmoothPageIndicator(
                  controller: _pageController,
                  count: onBoardingData.length,
                  effect: ExpandingDotsEffect(
                    activeDotColor: currentColor,
                    dotColor: currentColor.withOpacity(0.25),
                    dotHeight: SizeConfig.height * 0.01,
                    dotWidth: SizeConfig.height * 0.01, // circle
                    expansionFactor: 4,
                    spacing: SizeConfig.width * 0.015,
                  ),
                ),
                
                // Next / Start Button
                GestureDetector(
                  onTap: () {
                    if (_currentIndex == onBoardingData.length - 1) {
                        getIt<CacheHelper>().saveData(key: 'isOnboardingViewed', value: true);
                        Navigator.pushReplacementNamed(context, RouteNames.signInScreen);
                    } else {
                        _pageController.nextPage(
                          duration: const Duration(milliseconds: 600),
                          curve: Curves.easeInOutQuart,
                        );
                    }
                  },
                  child: AnimatedContainer(
                    duration: const Duration(milliseconds: 400),
                    curve: Curves.easeOutBack,
                    height: SizeConfig.height * 0.075,
                    width: _currentIndex == onBoardingData.length - 1 
                        ? SizeConfig.width * 0.45 
                        : SizeConfig.height * 0.075, // Perfect circle when not last
                    decoration: BoxDecoration(
                      color: currentColor,
                      borderRadius: BorderRadius.circular(SizeConfig.height * 0.04),
                      boxShadow: [
                        BoxShadow(
                          color: currentColor.withOpacity(0.4),
                          blurRadius: 15,
                          offset: const Offset(0, 8),
                        ),
                      ],
                    ),
                    child: Center(
                      child: AnimatedSwitcher(
                        duration: const Duration(milliseconds: 300),
                        transitionBuilder: (Widget child, Animation<double> animation) {
                          return FadeTransition(
                            opacity: animation,
                            child: ScaleTransition(scale: animation, child: child),
                          );
                        },
                        child: _currentIndex == onBoardingData.length - 1
                            ? Text(
                                "Get Started",
                                key: const ValueKey('text'),
                                style: AppTextStyles.title16WhiteBold.copyWith(
                                  letterSpacing: 0.5,
                                ),
                              )
                            : Icon(
                                Icons.arrow_forward_ios_rounded,
                                key: const ValueKey('icon'),
                                color: Colors.white,
                                size: SizeConfig.width * 0.05,
                              ),
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ).animate().fade(duration: 800.ms, delay: 300.ms),
        ],
      ),
    );
  }
}
