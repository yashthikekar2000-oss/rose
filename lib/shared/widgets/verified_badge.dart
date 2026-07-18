import 'package:flutter/material.dart';
import 'package:rose/core/icons/lucide_icons.dart';

import '../../core/theme/app_colors.dart';

/// Pink circle with a white check — the verified badge next to a name.
class VerifiedBadge extends StatelessWidget {
  final double size;

  const VerifiedBadge({super.key, this.size = 18});

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        color: AppColors.primary,
        shape: BoxShape.circle,
      ),
      alignment: Alignment.center,
      child: Icon(LucideIcons.check, size: size * 0.6, color: Colors.white),
    );
  }
}

/// Small colored status dot (online indicator, etc.).
class StatusDot extends StatelessWidget {
  final Color color;
  final double size;
  final Color? ring;

  const StatusDot({
    super.key,
    this.color = AppColors.online,
    this.size = 10,
    this.ring,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      width: size,
      height: size,
      decoration: BoxDecoration(
        color: color,
        shape: BoxShape.circle,
        border: ring != null ? Border.all(color: ring!, width: 1.5) : null,
      ),
    );
  }
}
