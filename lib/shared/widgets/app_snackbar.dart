import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

/// Floating dark pill snackbar (slide + fade in, auto-dismiss) shown above the
/// nav bar — used for "Compliment added ✨" and the send confirmation.
class AppSnackbar {
  static void show(
    BuildContext context,
    String message, {
    Duration duration = const Duration(milliseconds: 1800),
    double bottomMargin = 90,
  }) {
    final messenger = ScaffoldMessenger.of(context);
    messenger.clearSnackBars();
    messenger.showSnackBar(
      SnackBar(
        duration: duration,
        behavior: SnackBarBehavior.floating,
        backgroundColor: Colors.transparent,
        elevation: 0,
        padding: EdgeInsets.zero,
        margin: EdgeInsets.only(bottom: bottomMargin, left: 24, right: 24),
        content: Center(
          child: Container(
            padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 12),
            decoration: BoxDecoration(
              color: AppColors.snackDark,
              borderRadius: BorderRadius.circular(100),
              boxShadow: const [
                BoxShadow(
                    color: Color(0x33000000),
                    blurRadius: 16,
                    offset: Offset(0, 6)),
              ],
            ),
            child: Text(
              message,
              textAlign: TextAlign.center,
              style: AppTextStyles.chip.copyWith(color: Colors.white),
            ),
          ),
        ),
      ),
    );
  }
}
