import 'package:flutter/material.dart';

import '../../core/constants/app_constants.dart';
import '../../core/theme/app_colors.dart';

/// White circle with a 🌹 emoji. Appears after most profile sections.
class RoseSticker extends StatelessWidget {
  final double size;
  final bool alignRight;

  const RoseSticker({super.key, this.size = 36, this.alignRight = true});

  @override
  Widget build(BuildContext context) {
    final sticker = Container(
      width: size,
      height: size,
      decoration: const BoxDecoration(
        color: AppColors.surface,
        shape: BoxShape.circle,
        boxShadow: AppConstants.softShadow,
      ),
      alignment: Alignment.center,
      child: Text('🌹', style: TextStyle(fontSize: size * 0.5)),
    );

    if (!alignRight) return sticker;
    return Align(alignment: Alignment.centerRight, child: sticker);
  }
}
