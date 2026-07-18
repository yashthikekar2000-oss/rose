import 'package:flutter/material.dart';
import 'package:rose/core/icons/lucide_icons.dart';

import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../shared/widgets/app_network_image.dart';
import '../../../shared/widgets/gradient_progress_bar.dart';
import '../../../shared/widgets/verified_badge.dart';
import 'widgets/chat_bubbles.dart';

/// Aanya chat detail. UI only.
class ChatDetailPage extends StatelessWidget {
  final String avatarUrl;

  const ChatDetailPage({super.key, required this.avatarUrl});

  static Future<void> push(BuildContext context, {required String avatarUrl}) {
    return Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => ChatDetailPage(avatarUrl: avatarUrl)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: Column(
        children: [
          _Header(avatarUrl: avatarUrl),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 16, 16, 16),
              children: [
                const DatePill('Yesterday'),
                const SizedBox(height: 14),
                Text('Aanya · 8:42 PM', style: AppTextStyles.caption),
                const SizedBox(height: 12),
                OutgoingBubble(
                  avatarUrl: avatarUrl,
                  replyTo: '↩ Replying to photo…',
                  text: 'Love this look! 🌹 You look incredible here.',
                  time: '8:45 PM',
                ),
                const SizedBox(height: 14),
                const GiftMessageCard(
                  emoji: '🌹',
                  title: 'Premium Rose',
                  subtitle: '+500 Coins',
                  note: 'A token of my appreciation',
                  chipLabel: 'CLAIMED',
                  chipStyle: GiftChipStyle.claimed,
                ),
                const SizedBox(height: 18),
                const DatePill('Today'),
                const SizedBox(height: 14),
                const GiftMessageCard(
                  emoji: '☕',
                  title: 'Virtual Coffee',
                  subtitle: '+100 Coins',
                  note: 'Thinking of you this morning!',
                  chipLabel: 'UNCLAIMED',
                  chipStyle: GiftChipStyle.unclaimed,
                ),
                const SizedBox(height: 14),
                _privacyNote(),
                const SizedBox(height: 14),
                _dateInviteCard(),
                const SizedBox(height: 18),
                const DatePill('Today'),
                const SizedBox(height: 10),
                Center(
                  child: Text('You reacted to Aanya\'s About',
                      style: AppTextStyles.caption),
                ),
                const SizedBox(height: 12),
                OutgoingBubble(
                  avatarUrl: avatarUrl,
                  text: "If you're as fun in person as your profile, I'm in.",
                  time: '1:04 PM',
                ),
                const SizedBox(height: 14),
                const GiftMessageCard(
                  emoji: '🌹',
                  title: 'Rose',
                  subtitle: '🪙 10 coins',
                  subtitleColor: AppColors.coinAmber,
                  note: 'A little something to brighten your day 🌹',
                  chipLabel: 'SENT',
                  chipStyle: GiftChipStyle.sent,
                ),
              ],
            ),
          ),
          _InputBar(),
        ],
      ),
    );
  }

  Widget _privacyNote() {
    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: const Color(0xFFEDEAE6),
        borderRadius: BorderRadius.circular(14),
      ),
      child: Text(
        '🛡 Meet at the venue - your exact location stays private. Have a great date!',
        style: AppTextStyles.body
            .copyWith(color: AppColors.textSecondary, fontSize: 12),
      ),
    );
  }

  Widget _dateInviteCard() {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        border: Border.all(color: AppColors.primary.withValues(alpha: 0.25)),
        boxShadow: const [
          BoxShadow(
              color: Color(0x0F000000), blurRadius: 14, offset: Offset(0, 5)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Container(
            height: 96,
            decoration: BoxDecoration(
              color: AppColors.primarySoft,
              borderRadius: BorderRadius.circular(14),
            ),
            alignment: Alignment.center,
            child: const Icon(LucideIcons.mapPin,
                size: 34, color: AppColors.primary),
          ),
          const SizedBox(height: 10),
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
            decoration: BoxDecoration(
              color: AppColors.primarySoft,
              borderRadius: BorderRadius.circular(100),
            ),
            child: Text('🌹 Blue Tokai', style: AppTextStyles.chip),
          ),
          const SizedBox(height: 12),
          Row(
            children: [
              Expanded(
                child: _miniButton('Add to calendar', filled: true),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: _miniButton('Get directions', filled: false),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _miniButton(String label, {required bool filled}) {
    return Container(
      height: 44,
      alignment: Alignment.center,
      decoration: BoxDecoration(
        color: filled ? AppColors.primary : AppColors.surface,
        borderRadius: BorderRadius.circular(14),
        border: filled ? null : Border.all(color: const Color(0x22000000)),
      ),
      child: Text(
        label,
        style: AppTextStyles.chip.copyWith(
          color: filled ? Colors.white : AppColors.textPrimary,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _Header extends StatelessWidget {
  final String avatarUrl;
  const _Header({required this.avatarUrl});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.vertical(bottom: Radius.circular(24)),
        boxShadow: [
          BoxShadow(
              color: Color(0x0F000000), blurRadius: 14, offset: Offset(0, 6)),
        ],
      ),
      padding: EdgeInsets.only(
        top: MediaQuery.of(context).padding.top + 8,
        left: 12,
        right: 12,
        bottom: 14,
      ),
      child: Column(
        children: [
          Row(
            children: [
              _circle(LucideIcons.chevronLeft,
                  onTap: () => Navigator.of(context).pop()),
              const SizedBox(width: 8),
              ClipOval(
                child: AppNetworkImage(url: avatarUrl, width: 40, height: 40),
              ),
              const SizedBox(width: 10),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    FittedBox(
                      fit: BoxFit.scaleDown,
                      alignment: Alignment.centerLeft,
                      child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('Aanya',
                            style: AppTextStyles.tileValue
                                .copyWith(fontSize: 17, fontWeight: FontWeight.w800)),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: AppColors.textPrimary,
                            borderRadius: BorderRadius.circular(6),
                          ),
                          child: Text(
                            'PLATINUM',
                            style: AppTextStyles.caption.copyWith(
                              color: const Color(0xFFF3D27A),
                              fontSize: 9,
                              fontWeight: FontWeight.w800,
                              letterSpacing: 0.8,
                            ),
                          ),
                        ),
                      ],
                      ),
                    ),
                    const SizedBox(height: 3),
                    Row(
                      children: [
                        const StatusDot(size: 7, color: AppColors.online),
                        const SizedBox(width: 6),
                        Text('Online',
                            style: AppTextStyles.caption.copyWith(
                                color: AppColors.online,
                                fontSize: 11.5,
                                fontWeight: FontWeight.w500)),
                      ],
                    ),
                  ],
                ),
              ),
              _softCircle(LucideIcons.phone),
              const SizedBox(width: 8),
              _softCircle(LucideIcons.video),
              const SizedBox(width: 4),
              _circle(LucideIcons.moreVertical, plain: true, onTap: () {}),
            ],
          ),
          const SizedBox(height: 14),
          _relationshipProgress(),
        ],
      ),
    );
  }

  Widget _relationshipProgress() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            Flexible(
              child: Text('RELATIONSHIP PROGRESS',
                  maxLines: 1,
                  overflow: TextOverflow.ellipsis,
                  style: AppTextStyles.caption.copyWith(
                      fontWeight: FontWeight.w700, letterSpacing: 0.8)),
            ),
            const SizedBox(width: 8),
            Text('LEVEL 5',
                style: AppTextStyles.caption.copyWith(
                    color: AppColors.primary,
                    fontWeight: FontWeight.w800,
                    letterSpacing: 0.5)),
          ],
        ),
        const SizedBox(height: 8),
        const GradientProgressBar(value: 0.6),
        const SizedBox(height: 10),
        Row(
          children: [
            const Icon(LucideIcons.checkCircle,
                size: 15, color: AppColors.claimedText),
            const SizedBox(width: 6),
            Expanded(
              child: RichText(
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              text: TextSpan(
                style: AppTextStyles.caption
                    .copyWith(fontSize: 11.5, color: AppColors.textPrimary),
                children: const [
                  TextSpan(text: 'Milestone reached: '),
                  TextSpan(
                    text: 'Premium Badge unlocked',
                    style: TextStyle(
                        color: AppColors.primary, fontWeight: FontWeight.w700),
                  ),
                ],
              ),
            ),
            ),
          ],
        ),
        const SizedBox(height: 12),
        SizedBox(
          height: 36,
          child: ListView(
            scrollDirection: Axis.horizontal,
            children: [
              _progressChip('🎁 Gifts (12)', filled: true),
              const SizedBox(width: 8),
              _progressChip('💬 Compliments', filled: false),
              const SizedBox(width: 8),
              _progressChip('📅 Date Invites (3)', filled: false),
            ],
          ),
        ),
      ],
    );
  }

  Widget _progressChip(String label, {required bool filled}) {
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 8),
      decoration: BoxDecoration(
        color: filled ? AppColors.primary : AppColors.surface,
        borderRadius: BorderRadius.circular(100),
        border: filled ? null : Border.all(color: const Color(0x14000000)),
      ),
      child: Text(
        label,
        style: AppTextStyles.chip.copyWith(
          color: filled ? Colors.white : AppColors.textPrimary,
          fontSize: 12,
          fontWeight: FontWeight.w600,
        ),
      ),
    );
  }

  Widget _circle(IconData icon, {VoidCallback? onTap, bool plain = false}) {
    return GestureDetector(
      onTap: onTap,
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: 40,
        height: 40,
        decoration: BoxDecoration(
          color: plain ? Colors.transparent : AppColors.surface,
          shape: BoxShape.circle,
          boxShadow: plain
              ? null
              : const [
                  BoxShadow(
                      color: Color(0x12000000),
                      blurRadius: 8,
                      offset: Offset(0, 2)),
                ],
        ),
        alignment: Alignment.center,
        child: Icon(icon, size: 20, color: AppColors.textPrimary),
      ),
    );
  }

  Widget _softCircle(IconData icon) {
    return GestureDetector(
      onTap: () {}, // UI-only — feedback without action
      behavior: HitTestBehavior.opaque,
      child: Container(
        width: 40,
        height: 40,
        decoration: const BoxDecoration(
          color: AppColors.primarySoft,
          shape: BoxShape.circle,
        ),
        alignment: Alignment.center,
        child: Icon(icon, size: 18, color: AppColors.primary),
      ),
    );
  }
}

class _InputBar extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.surface,
      padding: EdgeInsets.only(
        left: 12,
        right: 12,
        top: 10,
        bottom: MediaQuery.of(context).padding.bottom + 10,
      ),
      child: Row(
        children: [
          _circleBtn(LucideIcons.plus),
          const SizedBox(width: 8),
          _circleBtn(LucideIcons.image),
          const SizedBox(width: 8),
          Expanded(
            child: Container(
              height: 44,
              padding: const EdgeInsets.symmetric(horizontal: 16),
              decoration: BoxDecoration(
                color: AppColors.bg,
                borderRadius: BorderRadius.circular(24),
              ),
              child: Row(
                children: [
                  Expanded(
                    child: Text('Message Aanya…',
                        style: AppTextStyles.body
                            .copyWith(color: AppColors.textSecondary)),
                  ),
                  const Icon(LucideIcons.mic,
                      size: 20, color: AppColors.textSecondary),
                ],
              ),
            ),
          ),
          const SizedBox(width: 8),
          Container(
            width: 44,
            height: 44,
            decoration: const BoxDecoration(
              color: AppColors.primary,
              shape: BoxShape.circle,
            ),
            alignment: Alignment.center,
            child: const Icon(LucideIcons.send, size: 20, color: Colors.white),
          ),
        ],
      ),
    );
  }

  Widget _circleBtn(IconData icon) {
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: AppColors.surface,
        shape: BoxShape.circle,
        border: Border.all(color: const Color(0x14000000)),
      ),
      alignment: Alignment.center,
      child: Icon(icon, size: 20, color: AppColors.textSecondary),
    );
  }
}
