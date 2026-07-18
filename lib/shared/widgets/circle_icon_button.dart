import 'package:flutter/material.dart';

import '../../core/theme/app_colors.dart';

/// White circular icon button used in the top bar, card corners and chat header.
/// Optionally shows a small red notification dot on the top-right.
class CircleIconButton extends StatelessWidget {
  final IconData icon;
  final double size;
  final double iconSize;
  final Color iconColor;
  final Color background;
  final bool showBadge;
  final VoidCallback? onTap;
  final List<BoxShadow>? shadow;

  const CircleIconButton({
    super.key,
    required this.icon,
    this.size = 44,
    this.iconSize = 20,
    this.iconColor = AppColors.textPrimary,
    this.background = AppColors.surface,
    this.showBadge = false,
    this.onTap,
    this.shadow,
  });

  @override
  Widget build(BuildContext context) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: size,
            height: size,
            decoration: BoxDecoration(
              color: background,
              shape: BoxShape.circle,
              boxShadow: shadow ??
                  const [
                    BoxShadow(
                      color: Color(0x14000000),
                      blurRadius: 10,
                      offset: Offset(0, 3),
                    ),
                  ],
            ),
            child: Icon(icon, size: iconSize, color: iconColor),
          ),
          if (showBadge)
            Positioned(
              top: 1,
              right: 1,
              child: Container(
                width: 9,
                height: 9,
                decoration: BoxDecoration(
                  color: AppColors.primary,
                  shape: BoxShape.circle,
                  border: Border.all(color: AppColors.surface, width: 1.5),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
