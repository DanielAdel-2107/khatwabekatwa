import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';

class SugarIndicator extends StatelessWidget {
  final double sugarLevel;
  const SugarIndicator({super.key, required this.sugarLevel});

  @override
  Widget build(BuildContext context) {
    Color indicatorColor = sugarLevel < 70 
        ? Colors.orange 
        : (sugarLevel > 180 ? Colors.red : Colors.green);
    
    String status = sugarLevel < 70 
        ? 'Low Sugar' 
        : (sugarLevel > 180 ? 'High Sugar' : 'Normal');

    return Column(
      children: [
        Stack(
          alignment: Alignment.center,
          children: [
            // Outer Pulsing Glow
            Container(
              height: 240,
              width: 240,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: indicatorColor.withOpacity(0.05),
              ),
            ).animate(onPlay: (c) => c.repeat())
             .scale(begin: const Offset(0.95, 0.95), end: const Offset(1.05, 1.05), duration: 2.seconds, curve: Curves.easeInOut)
             .fade(begin: 0.3, end: 0.7),
            
            Container(
              height: 210,
              width: 210,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(
                  color: indicatorColor.withOpacity(0.1),
                  width: 15,
                ),
              ),
            ).animate(onPlay: (c) => c.repeat())
             .scale(begin: const Offset(1.0, 1.0), end: const Offset(1.02, 1.02), duration: 2.seconds, curve: Curves.easeInOut),

            Container(
              height: 180,
              width: 180,
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                color: Colors.white,
                boxShadow: [
                  BoxShadow(
                    color: indicatorColor.withOpacity(0.2),
                    blurRadius: 30,
                    spreadRadius: 5,
                  )
                ],
              ),
              child: Column(
                mainAxisAlignment: MainAxisAlignment.center,
                children: [
                  Icon(
                    Icons.bloodtype_rounded,
                    color: indicatorColor,
                    size: 40,
                  ).animate(onPlay: (controller) => controller.repeat())
                   .scale(begin: const Offset(0.9, 0.9), end: const Offset(1.1, 1.1), duration: 1.5.seconds, curve: Curves.easeInOut)
                   .then().scale(begin: const Offset(1.1, 1.1), end: const Offset(0.9, 0.9), duration: 1.5.seconds, curve: Curves.easeInOut),
                  
                  Text(
                    '${sugarLevel.toInt()}',
                    style: AppTextStyles.title28BlackW700.copyWith(
                      fontSize: 48,
                      color: indicatorColor,
                      height: 1.1,
                    ),
                  ),
                  Text(
                    'mg/dL',
                    style: AppTextStyles.title14Grey,
                  ),
                ],
              ),
            ),
          ],
        ).animate().scale(duration: 800.ms, curve: Curves.elasticOut),
        const SizedBox(height: 24),
        Container(
          padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 8),
          decoration: BoxDecoration(
            color: indicatorColor.withOpacity(0.1),
            borderRadius: BorderRadius.circular(30),
            border: Border.all(color: indicatorColor.withOpacity(0.2)),
          ),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            children: [
              Container(
                width: 8,
                height: 8,
                decoration: BoxDecoration(
                  color: indicatorColor,
                  shape: BoxShape.circle,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                status,
                style: TextStyle(
                  color: indicatorColor,
                  fontWeight: FontWeight.bold,
                  fontSize: 16,
                ),
              ),
            ],
          ),
        ).animate().fade(delay: 400.ms).slideY(begin: 0.5, end: 0),
      ],
    );
  }
}
