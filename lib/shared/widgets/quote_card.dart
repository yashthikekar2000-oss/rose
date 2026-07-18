import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

/// White rounded card holding a small pink italic prompt label and a bold quote,
/// with a tiny 🌹 circle in the bottom-left corner.
class QuoteCard extends StatelessWidget {
  final String label;
  final String quote;

  const QuoteCard({super.key, required this.label, required this.quote});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(color: Color(0x0F000000), blurRadius: 18, offset: Offset(0, 6)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            label,
            style: AppTextStyles.chip.copyWith(
              color: AppColors.primary,
              fontStyle: FontStyle.italic,
              fontSize: 11.5,
              fontWeight: FontWeight.w600,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            quote,
            style: AppTextStyles.tileValue.copyWith(fontSize: 16, height: 1.4),
          ),
          const SizedBox(height: 12),
          Container(
            width: 26,
            height: 26,
            decoration: const BoxDecoration(
              color: AppColors.primarySoft,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: const Text('🌹', style: TextStyle(fontSize: 13)),
          ),
        ],
      ),
    );
  }
}
