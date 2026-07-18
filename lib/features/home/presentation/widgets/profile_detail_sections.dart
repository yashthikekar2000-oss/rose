import 'package:flutter/material.dart';
import 'package:rose/core/icons/lucide_icons.dart';

import '../../../../core/constants/assets.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../shared/widgets/app_network_image.dart';
import '../../../../shared/widgets/info_row_tile.dart';
import '../../../../shared/widgets/quote_card.dart';
import '../../../../shared/widgets/rose_sticker.dart';
import '../../../../shared/widgets/section_label.dart';
import '../../../../shared/widgets/stat_chip.dart';
import '../../domain/entities/user.dart';

/// The scrollable profile body revealed below the photo card. Template
/// copy = Ishita; name / age / city / dob / height / photos bind to [user].
class ProfileDetailSections extends StatelessWidget {
  final User user;

  const ProfileDetailSections({super.key, required this.user});

  @override
  Widget build(BuildContext context) {
    return Container(
      color: AppColors.bg,
      padding: const EdgeInsets.fromLTRB(16, 18, 16, 120),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _chipsRow(),
          const SizedBox(height: 22),

          const SectionLabel('About'),
          Text(
            'Building products by day, planning my next trek by night. '
            'Looking for someone equally driven and equally curious.',
            style: AppTextStyles.paragraph,
          ),
          const SizedBox(height: 12),
          const RoseSticker(),
          const SizedBox(height: 10),

          _divider(),
          const SectionLabel('The Basics'),
          _theBasics(),
          const SizedBox(height: 14),
          const RoseSticker(),
          const SizedBox(height: 18),

          _photo(Assets.hdCoffee, aspect: 16 / 10, asset: true),
          const SizedBox(height: 20),

          _videoIntroCard(),
          const SizedBox(height: 20),

          const QuoteCard(
            label: 'The way to win me over is…',
            quote: 'A good book rec and a strong chai opinion.',
          ),
          const SizedBox(height: 24),

          _divider(),
          const SectionLabel('Career & Ambition'),
          _career(),
          const SizedBox(height: 14),
          const RoseSticker(),
          const SizedBox(height: 18),

          const SectionLabel('Her Big Dream'),
          Text(
            'Launch her own sustainable Indian fashion label — handcrafted, slow '
            'fashion made with heart. Also wants to travel every fashion capital '
            'before 30.',
            style: AppTextStyles.paragraph,
          ),
          const SizedBox(height: 20),

          _photo(user.detailPhoto, aspect: 4 / 5, asset: true),
          const SizedBox(height: 20),

          const QuoteCard(
            label: 'My simple pleasures…',
            quote: 'Roadside chai after a long trek, no signal, good company.',
          ),
          const SizedBox(height: 24),

          _divider(),
          const SectionLabel('Interests & Hobbies'),
          _interests(),
          const SizedBox(height: 14),
          const RoseSticker(),
          const SizedBox(height: 18),

          const SectionLabel('Lifestyle'),
          _lifestyle(),
          const SizedBox(height: 22),

          _datingGoalBanner(),
          const SizedBox(height: 20),

          _photo(Assets.hdTrek, aspect: 4 / 5, asset: true),
          const SizedBox(height: 20),

          const QuoteCard(
            label: "We'll get along if…",
            quote: 'You can debate me for an hour and still want dessert after.',
          ),
        ],
      ),
    );
  }

  Widget _divider() => Padding(
        padding: const EdgeInsets.only(bottom: 18),
        child: Container(height: 1, color: AppColors.divider),
      );

  Widget _chipsRow() {
    return FittedBox(
      fit: BoxFit.scaleDown,
      alignment: Alignment.centerLeft,
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          StatChip.onCream(
              text: '${user.matchPct}% Match', dotColor: AppColors.matchBlue),
          const SizedBox(width: 8),
          StatChip.onCream(
              text: '${user.trustPct}% Trust', dotColor: AppColors.trustGreen),
          const SizedBox(width: 8),
          StatChip.onCream(
              text: '${user.replyTime} Replies', dotColor: AppColors.replyAmber),
        ],
      ),
    );
  }

  Widget _theBasics() {
    final city = user.city.isEmpty ? 'Pune' : user.city;
    return InfoCard(
      tiles: [
        InfoRowTile(
          icon: LucideIcons.cake,
          label: 'Age',
          value: '${user.age} years old',
          sub: user.dobDate,
        ),
        InfoRowTile(
          icon: LucideIcons.ruler,
          label: 'Height',
          value: '${user.height} (${user.heightCm} cm)',
        ),
        InfoRowTile(
          icon: LucideIcons.mapPin,
          label: 'Lives in',
          value: 'Koregaon park',
          sub: '$city, ${user.state}', // API city, state
        ),
        const InfoRowTile(
          icon: LucideIcons.heart,
          label: 'Love language',
          value: 'Compliment',
          sub: 'Words of affirmation',
        ),
        const InfoRowTile(
          icon: LucideIcons.flame,
          label: 'Religion',
          value: 'Hindu–Marathi',
        ),
        const InfoRowTile(
          icon: LucideIcons.users,
          label: 'Interested in',
          value: 'Women – Dating',
        ),
        const InfoRowTile(
          icon: LucideIcons.sparkles,
          label: 'Zodiac',
          value: 'Scorpio',
          sub: 'Loyal – Passionate – Intuitive',
        ),
        const InfoRowTile(
          icon: LucideIcons.languages,
          label: 'Mother tongue',
          value: 'Marathi',
        ),
        const InfoRowTile(
          icon: LucideIcons.phone,
          label: 'Communication style',
          value: 'Phone calls over texts',
        ),
      ],
    );
  }

  Widget _career() {
    return const InfoCard(
      tiles: [
        InfoRowTile(
          icon: LucideIcons.graduationCap,
          label: 'Education',
          value: 'NIFT Pune',
          sub: 'B. Des Fashion Design · 3rd year',
        ),
        InfoRowTile(
          icon: LucideIcons.briefcase,
          label: 'Work as',
          value: 'Fashion Design',
          sub: 'Freelance · 2 yrs exp',
        ),
        InfoRowTile(
          icon: LucideIcons.sparkle,
          label: 'Work style',
          value: 'Creative · Hybrid',
        ),
        InfoRowTile(
          icon: LucideIcons.trendingUp,
          label: 'Ambition level',
          value: 'HIGHLY DRIVEN',
        ),
      ],
    );
  }

  Widget _lifestyle() {
    return const InfoCard(
      tiles: [
        InfoRowTile(icon: LucideIcons.utensils, label: 'Diet', value: 'Vegetarian'),
        InfoRowTile(icon: LucideIcons.wine, label: 'Drinking', value: 'Socially'),
        InfoRowTile(
            icon: LucideIcons.cigaretteOff, label: 'Smoking', value: 'Non-smoker'),
        InfoRowTile(
          icon: LucideIcons.activity,
          label: 'Fitness',
          value: 'Gym 4×/week',
          sub: 'Yoga · Trekking',
        ),
        InfoRowTile(icon: LucideIcons.plane, label: 'Travel', value: '4–5 trips/year'),
        InfoRowTile(icon: LucideIcons.cat, label: 'Pets', value: 'Cat parent'),
        InfoRowTile(icon: LucideIcons.moon, label: 'Sleep', value: 'Night Owl'),
      ],
    );
  }

  Widget _interests() {
    const items = <(String, String)>[
      ('🧵', 'Travel'),
      ('☕', 'Coffee'),
      ('⛰', 'Trekking'),
      ('📖', 'Books'),
      ('🧘', 'Yoga'),
      ('🎵', 'Indie music'),
      ('🍳', 'Cooking'),
      ('📷', 'Photography'),
    ];
    return Wrap(
      spacing: 10,
      runSpacing: 10,
      children: [
        for (final (emoji, text) in items)
          Container(
            padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(100),
              boxShadow: const [
                BoxShadow(
                    color: Color(0x0D000000),
                    blurRadius: 10,
                    offset: Offset(0, 3)),
              ],
            ),
            child: Text(
              '$emoji  $text',
              style: AppTextStyles.chip.copyWith(fontSize: 13),
            ),
          ),
      ],
    );
  }

  Widget _datingGoalBanner() {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(18),
      decoration: BoxDecoration(
        color: AppColors.goalPink,
        borderRadius: BorderRadius.circular(20),
        boxShadow: const [
          BoxShadow(
              color: Color(0x33EA587A), blurRadius: 20, offset: Offset(0, 8)),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'DATING GOAL',
            style: AppTextStyles.sectionLabel.copyWith(
              color: Colors.white.withValues(alpha: 0.7),
            ),
          ),
          const SizedBox(height: 8),
          Text(
            'Long-term, marriage-open',
            style: AppTextStyles.cardTitle.copyWith(color: Colors.white, fontSize: 18),
          ),
          const SizedBox(height: 6),
          Text(
            'No pressure, no timelines — just looking for the right person to '
            'build something real with.',
            style: AppTextStyles.body.copyWith(
              color: Colors.white.withValues(alpha: 0.9),
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }

  Widget _videoIntroCard() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: AspectRatio(
        aspectRatio: 16 / 10,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(Assets.videoIntroThumb, fit: BoxFit.cover),
            const DecoratedBox(
              decoration: BoxDecoration(gradient: AppColors.photoScrim),
            ),
            Center(
              child: Container(
                width: 56,
                height: 56,
                decoration: const BoxDecoration(
                  color: Colors.white,
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: const Icon(Icons.play_arrow_rounded,
                    color: AppColors.textPrimary, size: 30),
              ),
            ),
            Positioned(
              left: 12,
              bottom: 12,
              child: Text(
                'Video intro · 0:28',
                style: AppTextStyles.chip.copyWith(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _photo(String path, {required double aspect, required bool asset}) {
    return ClipRRect(
      borderRadius: BorderRadius.circular(20),
      child: AspectRatio(
        aspectRatio: aspect,
        child: asset
            ? Image.asset(path, fit: BoxFit.cover)
            : AppNetworkImage(url: path, fit: BoxFit.cover),
      ),
    );
  }
}
