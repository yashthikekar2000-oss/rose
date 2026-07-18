import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

/// Small rounded chip with a leading colored dot: "• 74% Match".
///
/// Two variants:
///  * [StatChip.onPhoto]  — translucent slate over card photos, white text.
///  * [StatChip.onCream]  — white pill on the cream profile background, dark text.
class StatChip extends StatelessWidget {
  final String text;
  final Color dotColor;
  final Color background;
  final Color textColor;
  final bool showDot;

  const StatChip({
    super.key,
    required this.text,
    required this.dotColor,
    required this.background,
    required this.textColor,
    this.showDot = true,
  });

  factory StatChip.onPhoto({required String text, required Color dotColor}) {
    return StatChip(
      text: text,
      dotColor: dotColor,
      background: AppColors.chipOnPhoto,
      textColor: Colors.white,
    );
  }

  factory StatChip.onCream({required String text, required Color dotColor}) {
    return StatChip(
      text: text,
      dotColor: dotColor,
      background: AppColors.surface,
      textColor: AppColors.textPrimary,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
      decoration: BoxDecoration(
        color: background,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          if (showDot) ...[
            Container(
              width: 7,
              height: 7,
              decoration: BoxDecoration(color: dotColor, shape: BoxShape.circle),
            ),
            const SizedBox(width: 6),
          ],
          Text(text, style: AppTextStyles.chip.copyWith(color: textColor)),
        ],
      ),
    );
  }
}
