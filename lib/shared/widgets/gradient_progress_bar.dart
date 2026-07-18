import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';

/// Rounded progress bar that animates to [value] (0..1) on first build.
class GradientProgressBar extends StatelessWidget {
  final double value;
  final double height;
  final Gradient gradient;
  final Color trackColor;

  const GradientProgressBar({
    super.key,
    required this.value,
    this.height = 6,
    this.gradient = AppColors.progressBar,
    this.trackColor = const Color(0x1A000000),
  });

  @override
  Widget build(BuildContext context) {
    return LayoutBuilder(
      builder: (context, constraints) {
        final maxW = constraints.maxWidth;
        return Container(
          height: height,
          decoration: BoxDecoration(
            color: trackColor,
            borderRadius: BorderRadius.circular(100),
          ),
          child: Align(
            alignment: Alignment.centerLeft,
            child: TweenAnimationBuilder<double>(
              tween: Tween(begin: 0, end: value.clamp(0.0, 1.0)),
              duration: AppConstants.progressAnim,
              curve: Curves.easeOutCubic,
              builder: (context, v, _) {
                return Container(
                  width: maxW * v,
                  height: height,
                  decoration: BoxDecoration(
                    gradient: gradient,
                    borderRadius: BorderRadius.circular(100),
                  ),
                );
              },
            ),
          ),
        );
      },
    );
  }
}

/// Flat single-color progress bar used in the Messages list rows.
class FlatProgressBar extends StatelessWidget {
  final double value;
  final Color color;
  final double height;

  const FlatProgressBar({
    super.key,
    required this.value,
    required this.color,
    this.height = 4,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(100),
      child: TweenAnimationBuilder<double>(
        tween: Tween(begin: 0, end: value.clamp(0.0, 1.0)),
        duration: AppConstants.progressAnim,
        curve: Curves.easeOutCubic,
        builder: (context, v, _) => LinearProgressIndicator(
          value: v,
          minHeight: height,
          backgroundColor: color.withValues(alpha: 0.15),
          valueColor: AlwaysStoppedAnimation(color),
        ),
      ),
    );
  }
}
