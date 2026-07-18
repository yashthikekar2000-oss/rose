import 'package:flutter/material.dart';

import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/app_network_image.dart';

/// Center date pill ("YESTERDAY" / "TODAY").
class DatePill extends StatelessWidget {
  final String text;
  const DatePill(this.text, {super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Container(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 6),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(100),
        ),
        child: Text(
          text.toUpperCase(),
          style: AppTextStyles.caption.copyWith(
            fontSize: 10.5,
            fontWeight: FontWeight.w700,
            letterSpacing: 0.6,
          ),
        ),
      ),
    );
  }
}

/// Outgoing pink message bubble with an optional reply strip and a small avatar.
class OutgoingBubble extends StatelessWidget {
  final String text;
  final String time;
  final String? replyTo;
  final String avatarUrl;

  const OutgoingBubble({
    super.key,
    required this.text,
    required this.time,
    required this.avatarUrl,
    this.replyTo,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.end,
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        Flexible(
          child: Container(
            constraints: BoxConstraints(
                maxWidth: MediaQuery.of(context).size.width * 0.78),
            padding: const EdgeInsets.fromLTRB(14, 10, 14, 8),
            decoration: const BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.only(
                topLeft: Radius.circular(18),
                topRight: Radius.circular(18),
                bottomLeft: Radius.circular(18),
                bottomRight: Radius.circular(4),
              ),
            ),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                if (replyTo != null)
                  Container(
                    width: double.infinity,
                    margin: const EdgeInsets.only(bottom: 8),
                    padding:
                        const EdgeInsets.symmetric(horizontal: 10, vertical: 8),
                    decoration: BoxDecoration(
                      color: Colors.white.withValues(alpha: 0.18),
                      borderRadius: BorderRadius.circular(10),
                    ),
                    child: Text(
                      replyTo!,
                      style: AppTextStyles.caption.copyWith(
                        color: Colors.white,
                        fontStyle: FontStyle.italic,
                        fontSize: 11.5,
                      ),
                    ),
                  ),
                Text(
                  text,
                  style: AppTextStyles.body
                      .copyWith(color: Colors.white, fontSize: 14.5),
                ),
                const SizedBox(height: 4),
                Align(
                  alignment: Alignment.centerRight,
                  child: Text(
                    '$time ✓✓',
                    style: AppTextStyles.caption.copyWith(
                        color: Colors.white.withValues(alpha: 0.75), fontSize: 10),
                  ),
                ),
              ],
            ),
          ),
        ),
        const SizedBox(width: 6),
        ClipOval(
          child: AppNetworkImage(url: avatarUrl, width: 24, height: 24),
        ),
      ],
    );
  }
}

/// A received gift / rose card (Premium Rose, Virtual Coffee, Rose sent…).
class GiftMessageCard extends StatelessWidget {
  final String emoji;
  final String title;
  final String subtitle;
  final Color subtitleColor;
  final String note;
  final String chipLabel;
  final GiftChipStyle chipStyle;

  const GiftMessageCard({
    super.key,
    required this.emoji,
    required this.title,
    required this.subtitle,
    required this.note,
    required this.chipLabel,
    this.subtitleColor = AppColors.primary,
    this.chipStyle = GiftChipStyle.claimed,
  });

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
              color: Color(0x0F000000), blurRadius: 14, offset: Offset(0, 5)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Row(
            children: [
              Container(
                width: 48,
                height: 48,
                decoration: BoxDecoration(
                  color: AppColors.primarySoft,
                  borderRadius: BorderRadius.circular(14),
                ),
                alignment: Alignment.center,
                child: Text(emoji, style: const TextStyle(fontSize: 24)),
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text(title,
                        style: AppTextStyles.tileValue
                            .copyWith(fontSize: 15, fontWeight: FontWeight.w800)),
                    const SizedBox(height: 2),
                    Text(subtitle,
                        style: AppTextStyles.chip.copyWith(
                            color: subtitleColor,
                            fontSize: 12.5,
                            fontWeight: FontWeight.w700)),
                  ],
                ),
              ),
              _chip(),
            ],
          ),
          const SizedBox(height: 10),
          Text(
            note,
            style: AppTextStyles.body.copyWith(
              color: AppColors.textSecondary,
              fontStyle: FontStyle.italic,
              fontSize: 12.5,
            ),
          ),
        ],
      ),
    );
  }

  Widget _chip() {
    late Color bg;
    late Color fg;
    Border? border;
    switch (chipStyle) {
      case GiftChipStyle.claimed:
        bg = AppColors.claimedMint;
        fg = AppColors.claimedText;
        break;
      case GiftChipStyle.unclaimed:
        bg = AppColors.surface;
        fg = AppColors.primary;
        border = Border.all(color: AppColors.primary, width: 1.2);
        break;
      case GiftChipStyle.sent:
        bg = AppColors.surface;
        fg = AppColors.textSecondary;
        border = Border.all(color: const Color(0x33000000));
        break;
    }
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 6),
      decoration: BoxDecoration(
        color: bg,
        border: border,
        borderRadius: BorderRadius.circular(100),
      ),
      child: Text(
        chipLabel,
        style: AppTextStyles.caption.copyWith(
            color: fg, fontSize: 10, fontWeight: FontWeight.w800),
      ),
    );
  }
}

enum GiftChipStyle { claimed, unclaimed, sent }
