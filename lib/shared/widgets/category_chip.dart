import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

/// Selectable pill chip (Compliment Ideas categories, Date Now segmented tabs,
/// Messages / Notifications filters). Animates its color on selection change.
class CategoryChip extends StatelessWidget {
  final String label;
  final bool selected;
  final VoidCallback? onTap;

  /// When true, the selected style is the soft-pink/outlined "Today" variant
  /// instead of the solid primary fill.
  final bool softSelected;

  const CategoryChip({
    super.key,
    required this.label,
    required this.selected,
    this.onTap,
    this.softSelected = false,
  });

  @override
  Widget build(BuildContext context) {
    final Color bg;
    final Color fg;
    Border? border;

    if (selected && softSelected) {
      bg = AppColors.primarySoft;
      fg = AppColors.primary;
      border = Border.all(color: AppColors.primary, width: 1.4);
    } else if (selected) {
      bg = AppColors.primary;
      fg = Colors.white;
    } else {
      bg = AppColors.surface;
      fg = AppColors.textPrimary;
      border = Border.all(color: const Color(0x0F000000));
    }

    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: AnimatedContainer(
        duration: AppConstants.colorTween,
        padding: const EdgeInsets.symmetric(horizontal: 18, vertical: 10),
        decoration: BoxDecoration(
          color: bg,
          border: border,
          borderRadius: BorderRadius.circular(100),
        ),
        child: Text(
          label,
          style: AppTextStyles.chip
              .copyWith(color: fg, fontWeight: FontWeight.w600),
        ),
      ),
    );
  }
}
