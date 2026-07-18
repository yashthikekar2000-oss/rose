import 'package:flutter/material.dart';
import 'package:rose/core/icons/lucide_icons.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';
import '../../core/theme/app_text_styles.dart';

class NavItem {
  final IconData icon;

  /// Optional alternate icon shown when this tab is the active one
  /// (Date Now shows a clock instead of play-circle when active).
  final IconData? activeIcon;
  final String label;

  const NavItem({required this.icon, required this.label, this.activeIcon});
}

/// Custom white bottom bar. Instant tab switch, animated active color.
class AppBottomNav extends StatelessWidget {
  final int currentIndex;
  final ValueChanged<int> onTap;

  const AppBottomNav({
    super.key,
    required this.currentIndex,
    required this.onTap,
  });

  static const List<NavItem> items = [
    NavItem(icon: LucideIcons.home, label: 'Home'),
    NavItem(
        icon: LucideIcons.playCircle,
        activeIcon: LucideIcons.clock,
        label: 'Date Now'),
    NavItem(icon: LucideIcons.heart, label: 'Admirers'),
    NavItem(icon: LucideIcons.messageCircle, label: 'Chat'),
    NavItem(icon: LucideIcons.calendar, label: 'Events'),
  ];

  @override
  Widget build(BuildContext context) {
    final bottomInset = MediaQuery.of(context).padding.bottom;
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        boxShadow: [
          BoxShadow(
            color: Color(0x12000000),
            blurRadius: 16,
            offset: Offset(0, -3),
          ),
        ],
      ),
      padding: EdgeInsets.only(bottom: bottomInset),
      child: SizedBox(
        height: AppConstants.bottomNavHeight,
        child: Row(
          children: [
            for (var i = 0; i < items.length; i++)
              Expanded(child: _buildItem(i)),
          ],
        ),
      ),
    );
  }

  Widget _buildItem(int index) {
    final item = items[index];
    final active = index == currentIndex;
    final color =
        active ? AppColors.primary : AppColors.textPrimary.withValues(alpha: 0.85);
    final icon = active ? (item.activeIcon ?? item.icon) : item.icon;

    return GestureDetector(
      onTap: () => onTap(index),
      behavior: HitTestBehavior.opaque,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          AnimatedContainer(
            duration: AppConstants.colorTween,
            child: Icon(icon, size: 24, color: color),
          ),
          const SizedBox(height: 4),
          Text(
            item.label,
            style: AppTextStyles.navLabel.copyWith(color: color),
          ),
        ],
      ),
    );
  }
}
