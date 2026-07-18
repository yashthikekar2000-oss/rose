import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

enum PillButtonVariant { filled, outline, disabled }

/// Primary big action button (height 52, radius 26) and its outline / disabled
/// variants. Used for "Send Compliment", "Use this compliment", "Retry", etc.
class PillButton extends StatelessWidget {
  final String label;
  final VoidCallback? onTap;
  final PillButtonVariant variant;
  final double height;
  final Widget? leading;
  final bool expand;

  const PillButton({
    super.key,
    required this.label,
    this.onTap,
    this.variant = PillButtonVariant.filled,
    this.height = AppConstants.buttonHeight,
    this.leading,
    this.expand = true,
  });

  @override
  Widget build(BuildContext context) {
    final bool enabled = variant != PillButtonVariant.disabled && onTap != null;

    late final Color bg;
    late final Color fg;
    Border? border;

    switch (variant) {
      case PillButtonVariant.filled:
        bg = AppColors.primary;
        fg = Colors.white;
        break;
      case PillButtonVariant.outline:
        bg = AppColors.surface;
        fg = AppColors.primary;
        border = Border.all(color: AppColors.primary, width: 1.4);
        break;
      case PillButtonVariant.disabled:
        bg = AppColors.primaryPale;
        fg = Colors.white;
        break;
    }

    final child = Container(
      height: height,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: bg,
        border: border,
        borderRadius: BorderRadius.circular(AppConstants.buttonRadius),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          if (leading != null) ...[leading!, const SizedBox(width: 8)],
          Flexible(
            child: Text(
              label,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: AppTextStyles.tileValue.copyWith(
                color: fg,
                fontWeight: FontWeight.w700,
                fontSize: 15,
              ),
            ),
          ),
        ],
      ),
    );

    final tappable = GestureDetector(
      onTap: enabled ? onTap : null,
      behavior: HitTestBehavior.opaque,
      child: child,
    );

    return expand ? SizedBox(width: double.infinity, child: tappable) : tappable;
  }
}
