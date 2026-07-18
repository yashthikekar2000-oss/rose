import 'package:flutter/material.dart';
import 'package:rose/core/icons/lucide_icons.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/circle_icon_button.dart';

/// The pinned Home header.
class HomeTopBar extends StatelessWidget {
  final VoidCallback onBell;

  const HomeTopBar({super.key, required this.onBell});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
      child: Row(
        children: [
          const CircleIconButton(icon: LucideIcons.menu, size: 44, iconSize: 20),
          const Spacer(),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 9),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(100),
              boxShadow: const [
                BoxShadow(
                    color: Color(0x12000000),
                    blurRadius: 10,
                    offset: Offset(0, 3)),
              ],
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Container(
                  width: 8,
                  height: 8,
                  decoration: const BoxDecoration(
                    color: AppColors.primary,
                    shape: BoxShape.circle,
                  ),
                ),
                const SizedBox(width: 8),
                Text(
                  'Daily 25',
                  style: AppTextStyles.tileValue.copyWith(fontSize: 13),
                ),
              ],
            ),
          ),
          const Spacer(),
          const CircleIconButton(icon: LucideIcons.zap, size: 40, iconSize: 18),
          const SizedBox(width: 8),
          const CircleIconButton(
              icon: LucideIcons.slidersHorizontal, size: 40, iconSize: 18),
          const SizedBox(width: 8),
          CircleIconButton(
            icon: LucideIcons.bell,
            size: 40,
            iconSize: 18,
            showBadge: true,
            onTap: onBell,
          ),
        ],
      ),
    );
  }
}
