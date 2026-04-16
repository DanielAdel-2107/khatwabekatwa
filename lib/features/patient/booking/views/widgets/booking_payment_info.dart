import 'package:flutter/material.dart';
import 'package:flutter_animate/flutter_animate.dart';
import 'package:khatwabekatwa/core/utils/styles/app_text_styles.dart';

class BookingPaymentInfo extends StatelessWidget {
  const BookingPaymentInfo({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: Colors.amber.withOpacity(0.05),
        borderRadius: BorderRadius.circular(20),
        border: Border.all(color: Colors.amber.withOpacity(0.2)),
      ),
      child: Row(
        children: [
          const Icon(Icons.info_outline_rounded, color: Colors.amber),
          const SizedBox(width: 12),
          Expanded(
            child: Text(
              'Payment will be processed after confirmation.',
              style: AppTextStyles.title12Grey.copyWith(color: Colors.brown[700]),
            ),
          ),
        ],
      ),
    ).animate().fade(delay: 400.ms);
  }
}
