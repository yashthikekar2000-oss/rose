import 'package:flutter/material.dart';
import 'package:rose/core/icons/lucide_icons.dart';

import '../../../../core/constants/app_constants.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/circle_icon_button.dart';
import '../../../../shared/widgets/stat_chip.dart';
import '../../../../shared/widgets/verified_badge.dart';
import '../../domain/entities/user.dart';

/// The full-bleed photo card with its bottom overlay. Purely visual —
/// the swipe stack drives gestures and the LIKE / NOPE stamps.
class ProfileCard extends StatelessWidget {
  final User user;
  final bool showTopButtons;
  final bool canUndo;
  final VoidCallback? onUndo;
  final VoidCallback? onMore;
  final VoidCallback? onRose;

  const ProfileCard({
    super.key,
    required this.user,
    this.showTopButtons = true,
    this.canUndo = false,
    this.onUndo,
    this.onMore,
    this.onRose,
  });

  @override
  Widget build(BuildContext context) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(AppConstants.cardPhotoRadius),
      child: Stack(
        fit: StackFit.expand,
        children: [
          // Sharp local HD portrait (gender-matched, stable per user) — the API
          // only serves a blurry 128px thumbnail.
          Image.asset(
            user.cardPhoto,
            fit: BoxFit.cover,
            errorBuilder: (_, __, ___) =>
                Container(color: AppColors.primarySoft),
          ),
          const DecoratedBox(
            decoration: BoxDecoration(gradient: AppColors.photoScrim),
          ),
          if (showTopButtons)
            Positioned(
              top: 14,
              left: 14,
              child: CircleIconButton(
                icon: LucideIcons.rotateCcw,
                size: 40,
                iconSize: 18,
                iconColor: canUndo
                    ? AppColors.textPrimary
                    : AppColors.textPrimary.withValues(alpha: 0.35),
                onTap: canUndo ? onUndo : null,
              ),
            ),
          if (showTopButtons)
            Positioned(
              top: 14,
              right: 14,
              child: CircleIconButton(
                icon: LucideIcons.moreVertical,
                size: 40,
                iconSize: 18,
                onTap: onMore,
              ),
            ),
          Positioned(
            left: 0,
            right: 0,
            bottom: 0,
            child: _overlayContent(),
          ),
          Positioned(
            right: 16,
            bottom: 96,
            child: _roseFab(),
          ),
        ],
      ),
    );
  }

  Widget _overlayContent() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 16, 16, 20),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                StatChip.onPhoto(
                    text: '${user.matchPct}% Match', dotColor: AppColors.matchBlue),
                const SizedBox(width: 8),
                StatChip.onPhoto(
                    text: '${user.trustPct}% Trust', dotColor: AppColors.trustGreen),
                const SizedBox(width: 8),
                StatChip.onPhoto(
                    text: '${user.replyTime} Reply', dotColor: AppColors.replyAmber),
              ],
            ),
          ),
          const SizedBox(height: 14),
          Row(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (user.online) ...[
                const StatusDot(size: 10, color: AppColors.online),
                const SizedBox(width: 8),
              ],
              Flexible(
                child: Text(
                  user.name,
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.displayName,
                ),
              ),
              const SizedBox(width: 8),
              Text(
                '${user.age}',
                style: AppTextStyles.displayName.copyWith(
                  fontSize: 24,
                  fontWeight: FontWeight.w700,
                  color: Colors.white.withValues(alpha: 0.9),
                ),
              ),
              const SizedBox(width: 6),
              const VerifiedBadge(),
            ],
          ),
          const SizedBox(height: 10),
          _infoRow(LucideIcons.mapPin, '${user.city} · ${user.distanceKm} km away'),
          const SizedBox(height: 6),
          _infoRow(LucideIcons.briefcase, '${user.profession} · ${user.height}'),
          const SizedBox(height: 6),
          _infoRow(LucideIcons.heart, 'Serious relationship'),
        ],
      ),
    );
  }

  Widget _infoRow(IconData icon, String text) {
    return Row(
      children: [
        Icon(icon, size: 14, color: Colors.white.withValues(alpha: 0.9)),
        const SizedBox(width: 8),
        Flexible(
          child: Text(
            text,
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.body.copyWith(
              color: Colors.white.withValues(alpha: 0.9),
              fontSize: 13.5,
            ),
          ),
        ),
      ],
    );
  }

  Widget _roseFab() {
    return GestureDetector(
      onTap: onRose,
      behavior: HitTestBehavior.opaque,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          Container(
            width: 52,
            height: 52,
            decoration: const BoxDecoration(
              color: Colors.white,
              shape: BoxShape.circle,
              boxShadow: [
                BoxShadow(
                    color: Color(0x33000000),
                    blurRadius: 14,
                    offset: Offset(0, 6)),
              ],
            ),
            alignment: Alignment.center,
            child: const Text('🌹', style: TextStyle(fontSize: 24)),
          ),
          Positioned(
            top: 2,
            right: 2,
            child: Container(
              width: 12,
              height: 12,
              decoration: BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
                border: Border.all(color: Colors.white, width: 2),
              ),
            ),
          ),
        ],
      ),
    );
  }
}
