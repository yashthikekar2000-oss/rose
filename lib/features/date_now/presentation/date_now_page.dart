import 'package:flutter/material.dart';
import 'package:rose/core/icons/lucide_icons.dart';

import '../../../core/constants/assets.dart';
import '../../../core/constants/demo_avatars.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../shared/widgets/app_network_image.dart';
import '../../../shared/widgets/category_chip.dart';
import '../../../shared/widgets/pill_button.dart';

/// Date Now tab.
class DateNowPage extends StatefulWidget {
  const DateNowPage({super.key});

  @override
  State<DateNowPage> createState() => _DateNowPageState();
}

class _DateNowPageState extends State<DateNowPage> {
  int _tab = 0;
  static const _tabs = ['Today', 'Tomorrow', 'Weekend'];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          _header(),
          const SizedBox(height: 14),
          _segmented(),
          const SizedBox(height: 16),
          Expanded(
            child: ListView(
              padding: const EdgeInsets.fromLTRB(16, 0, 16, 12),
              children: [_eventCard()],
            ),
          ),
          _bottomActions(),
        ],
      ),
    );
  }

  Widget _header() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
      child: Row(
        children: [
          Flexible(
            child: RichText(
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              text: TextSpan(
                style: AppTextStyles.pageTitle,
                children: const [
                  TextSpan(text: 'Date '),
                  TextSpan(
                      text: 'Now', style: TextStyle(color: AppColors.primary)),
                ],
              ),
            ),
          ),
          const Spacer(),
          Container(
            padding: const EdgeInsets.fromLTRB(14, 8, 8, 8),
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(100),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('📅', style: TextStyle(fontSize: 14)),
                const SizedBox(width: 6),
                Text('My Plans',
                    style: AppTextStyles.chip.copyWith(
                        color: Colors.white, fontWeight: FontWeight.w700)),
                const SizedBox(width: 8),
                Container(
                  width: 22,
                  height: 22,
                  decoration: const BoxDecoration(
                    color: Colors.white,
                    shape: BoxShape.circle,
                  ),
                  alignment: Alignment.center,
                  child: Text('2',
                      style: AppTextStyles.caption.copyWith(
                          color: AppColors.primary,
                          fontSize: 11,
                          fontWeight: FontWeight.w800)),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _segmented() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16),
      child: FittedBox(
        fit: BoxFit.scaleDown,
        alignment: Alignment.centerLeft,
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < _tabs.length; i++) ...[
              CategoryChip(
                label: _tabs[i],
                selected: i == _tab,
                softSelected: true,
                onTap: () => setState(() => _tab = i),
              ),
              if (i != _tabs.length - 1) const SizedBox(width: 10),
            ],
          ],
        ),
      ),
    );
  }

  Widget _eventCard() {
    return ClipRRect(
      borderRadius: BorderRadius.circular(28),
      child: AspectRatio(
        aspectRatio: 3 / 4.1,
        child: Stack(
          fit: StackFit.expand,
          children: [
            Image.asset(Assets.hdPasta, fit: BoxFit.cover),
            const DecoratedBox(
              decoration: BoxDecoration(gradient: AppColors.photoScrim),
            ),
            // Top-left status chips
            Positioned(
              top: 14,
              left: 14,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                    decoration: BoxDecoration(
                      color: AppColors.liveMint,
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Container(
                          width: 8,
                          height: 8,
                          decoration: const BoxDecoration(
                            color: AppColors.liveText,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 6),
                        Text('Live · Olive Bar, Mahalaxmi',
                            style: AppTextStyles.chip.copyWith(
                                color: AppColors.liveText,
                                fontWeight: FontWeight.w700,
                                fontSize: 12)),
                      ],
                    ),
                  ),
                  const SizedBox(height: 8),
                  Container(
                    padding:
                        const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                    decoration: BoxDecoration(
                      color: AppColors.chipOnPhoto,
                      borderRadius: BorderRadius.circular(100),
                    ),
                    child: Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        const Icon(LucideIcons.mapPin,
                            size: 13, color: AppColors.primary),
                        const SizedBox(width: 5),
                        Text('3.4 km away',
                            style: AppTextStyles.chip
                                .copyWith(color: Colors.white, fontSize: 12)),
                      ],
                    ),
                  ),
                ],
              ),
            ),
            Positioned(left: 0, right: 0, bottom: 0, child: _eventContent()),
          ],
        ),
      ),
    );
  }

  Widget _eventContent() {
    Widget slateChip(String text) => Container(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
          decoration: BoxDecoration(
            color: AppColors.chipOnPhoto,
            borderRadius: BorderRadius.circular(100),
          ),
          child: Text(text,
              style: AppTextStyles.chip.copyWith(color: Colors.white, fontSize: 12)),
        );

    return Padding(
      padding: const EdgeInsets.all(16),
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
                Container(
                  padding:
                      const EdgeInsets.symmetric(horizontal: 12, vertical: 7),
                  decoration: BoxDecoration(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(100),
                  ),
                  child: Text('🔖 TODAY',
                      style: AppTextStyles.chip.copyWith(
                          color: Colors.white,
                          fontSize: 12,
                          fontWeight: FontWeight.w700)),
                ),
                const SizedBox(width: 8),
                slateChip('🕗 8:30 PM'),
                const SizedBox(width: 8),
                slateChip('🍴 Dinner'),
              ],
            ),
          ),
          const SizedBox(height: 12),
          Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Text('Pasta & Honest Chats',
                        style: AppTextStyles.cardTitle
                            .copyWith(color: Colors.white)),
                    const SizedBox(height: 4),
                    Text('Foodie looking for a dinner buddy 🍝',
                        style: AppTextStyles.body.copyWith(
                            color: Colors.white.withValues(alpha: 0.8),
                            fontSize: 13)),
                  ],
                ),
              ),
              Container(
                width: 34,
                height: 34,
                decoration: BoxDecoration(
                  color: Colors.white.withValues(alpha: 0.18),
                  shape: BoxShape.circle,
                ),
                alignment: Alignment.center,
                child: const Icon(LucideIcons.flag, size: 16, color: Colors.white),
              ),
            ],
          ),
          const SizedBox(height: 12),
          FittedBox(
            fit: BoxFit.scaleDown,
            alignment: Alignment.centerLeft,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                slateChip('💜 88% match'),
                const SizedBox(width: 8),
                slateChip('👥 Just 1'),
                const SizedBox(width: 8),
                slateChip("🤝 I'll pay"),
              ],
            ),
          ),
          const SizedBox(height: 12),
          _hostCard(),
        ],
      ),
    );
  }

  Widget _hostCard() {
    return Container(
      padding: const EdgeInsets.all(10),
      decoration: BoxDecoration(
        color: Colors.black.withValues(alpha: 0.35),
        borderRadius: BorderRadius.circular(18),
      ),
      child: Row(
        children: [
          Container(
            padding: const EdgeInsets.all(2),
            decoration: const BoxDecoration(
              shape: BoxShape.circle,
              gradient: LinearGradient(
                  colors: [AppColors.primary, Color(0xFFF6A5BC)]),
            ),
            child: ClipOval(
              child: AppNetworkImage(url: DemoAvatars.woman(50), width: 40, height: 40),
            ),
          ),
          const SizedBox(width: 10),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisSize: MainAxisSize.min,
              children: [
                Row(
                  children: [
                    Flexible(
                      child: Text('Ananya, 25',
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                          style: AppTextStyles.tileValue.copyWith(
                              color: Colors.white,
                              fontSize: 14,
                              fontWeight: FontWeight.w800)),
                    ),
                    const SizedBox(width: 5),
                    const Icon(LucideIcons.check,
                        size: 13, color: Colors.white),
                  ],
                ),
                const SizedBox(height: 2),
                Text('she/her · Foodie',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.caption.copyWith(
                        color: Colors.white.withValues(alpha: 0.6), fontSize: 11.5)),
              ],
            ),
          ),
          Text('Profile →',
              style: AppTextStyles.chip.copyWith(
                  color: Colors.white, fontWeight: FontWeight.w700, fontSize: 12.5)),
        ],
      ),
    );
  }

  Widget _bottomActions() {
    return Container(
      color: AppColors.bg,
      padding: EdgeInsets.only(
        left: 16,
        right: 16,
        top: 10,
        bottom: MediaQuery.of(context).padding.bottom + 8,
      ),
      child: Row(
        children: [
          const Expanded(
            flex: 38,
            child: PillButton(
              label: '✕ Skip',
              variant: PillButtonVariant.outline,
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            flex: 58,
            child: PillButton(
              label: '📅 Request Date',
              onTap: () {},
            ),
          ),
        ],
      ),
    );
  }
}
