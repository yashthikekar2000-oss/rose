import 'package:flutter/material.dart';
import 'package:shimmer/shimmer.dart';

import '../../core/constants/app_constants.dart';

/// Loading skeleton shaped exactly like the Home card screen.
class ShimmerHomeSkeleton extends StatelessWidget {
  const ShimmerHomeSkeleton({super.key});

  @override
  Widget build(BuildContext context) {
    Widget block(double w, double h, {double r = 100}) => Container(
          width: w,
          height: h,
          decoration: BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.circular(r),
          ),
        );

    return Shimmer.fromColors(
      period: AppConstants.shimmer,
      baseColor: const Color(0xFFE7DFD6),
      highlightColor: const Color(0xFFF6F0EA),
      child: Padding(
        padding: const EdgeInsets.fromLTRB(8, 4, 8, 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Expanded(
              child: Container(
                width: double.infinity,
                decoration: BoxDecoration(
                  color: Colors.white,
                  borderRadius:
                      BorderRadius.circular(AppConstants.cardPhotoRadius),
                ),
                child: Padding(
                  padding: const EdgeInsets.all(16),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Row(
                        children: [
                          block(84, 26),
                          const SizedBox(width: 8),
                          block(84, 26),
                          const SizedBox(width: 8),
                          block(84, 26),
                        ],
                      ),
                      const SizedBox(height: 14),
                      block(180, 30, r: 10),
                      const SizedBox(height: 12),
                      block(150, 14),
                      const SizedBox(height: 8),
                      block(190, 14),
                      const SizedBox(height: 8),
                      block(140, 14),
                    ],
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
