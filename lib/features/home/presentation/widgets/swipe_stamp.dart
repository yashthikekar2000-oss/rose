import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';

/// The rotated "LIKE" / "NOPE" stamp that fades in with drag distance.
class SwipeStamp extends StatelessWidget {
  final String text;
  final Color color;
  final double angle; // radians
  final double opacity;

  const SwipeStamp({
    super.key,
    required this.text,
    required this.color,
    required this.angle,
    required this.opacity,
  });

  @override
  Widget build(BuildContext context) {
    return Opacity(
      opacity: opacity.clamp(0.0, 1.0),
      child: Transform.rotate(
        angle: angle,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
          decoration: BoxDecoration(
            border: Border.all(color: color, width: 3),
            borderRadius: BorderRadius.circular(10),
          ),
          child: Text(
            text,
            style: AppTextStyles.displayName.copyWith(
              color: color,
              fontSize: 32,
              fontWeight: FontWeight.w900,
              letterSpacing: 2,
            ),
          ),
        ),
      ),
    );
  }

  static Color get like => AppColors.likeGreen;
  static Color get nope => AppColors.nopeRed;
}
