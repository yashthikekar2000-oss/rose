import 'package:flutter/material.dart';
import 'package:rose/core/icons/lucide_icons.dart';

import '../../../core/constants/demo_avatars.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../shared/widgets/app_network_image.dart';
import '../../../shared/widgets/category_chip.dart';
import '../../../shared/widgets/gradient_progress_bar.dart';
import '../../../shared/widgets/verified_badge.dart';
import 'chat_detail_page.dart';

/// Chat tab — Messages list. Tapping Aanya opens the chat detail.
class MessagesPage extends StatefulWidget {
  const MessagesPage({super.key});

  @override
  State<MessagesPage> createState() => _MessagesPageState();
}

class _MessagesPageState extends State<MessagesPage> {
  int _filter = 0;
  static const _filters = ['All', 'Unread', 'Online', 'Nearby', 'Date Invites'];

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: ListView(
        padding: const EdgeInsets.fromLTRB(16, 8, 16, 24),
        children: [
          Row(
            children: [
              Text('Messages', style: AppTextStyles.pageTitle),
              const Spacer(),
              _circle(LucideIcons.settings),
            ],
          ),
          const SizedBox(height: 16),
          _searchField(),
          const SizedBox(height: 20),
          Row(
            children: [
              Text('NEW MATCHES', style: AppTextStyles.sectionLabel),
              const Spacer(),
              Text('See all →',
                  style: AppTextStyles.caption.copyWith(fontSize: 11.5)),
            ],
          ),
          const SizedBox(height: 12),
          _newMatchesRow(),
          const SizedBox(height: 18),
          _filterChips(),
          const SizedBox(height: 16),
          ..._conversations(),
        ],
      ),
    );
  }

  Widget _searchField() {
    return Container(
      height: 48,
      padding: const EdgeInsets.symmetric(horizontal: 16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
      ),
      child: Row(
        children: [
          const Icon(LucideIcons.search,
              size: 18, color: AppColors.textSecondary),
          const SizedBox(width: 10),
          Expanded(
            child: TextField(
              cursorColor: AppColors.primary,
              style: AppTextStyles.body,
              decoration: InputDecoration(
                isCollapsed: true,
                border: InputBorder.none,
                hintText: 'Search matches or messages',
                hintStyle:
                    AppTextStyles.body.copyWith(color: AppColors.textSecondary),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _newMatchesRow() {
    final matches = <(_MatchBadge, String, String)>[
      (_MatchBadge.newLabel, 'Sarah', DemoAvatars.sarah),
      (_MatchBadge.count, 'Ariya', DemoAvatars.ariya),
      (_MatchBadge.none, 'Liam', DemoAvatars.liam),
      (_MatchBadge.video, 'Chloe', DemoAvatars.chloe),
      (_MatchBadge.none, 'Dev', DemoAvatars.dev),
    ];
    return SizedBox(
      height: 96,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: matches.length,
        separatorBuilder: (_, __) => const SizedBox(width: 14),
        itemBuilder: (context, i) {
          final (badge, name, url) = matches[i];
          return _NewMatchAvatar(badge: badge, name: name, url: url);
        },
      ),
    );
  }

  Widget _filterChips() {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        itemCount: _filters.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, i) => CategoryChip(
          label: _filters[i],
          selected: i == _filter,
          onTap: () => setState(() => _filter = i),
        ),
      ),
    );
  }

  List<Widget> _conversations() {
    final items = [
      _Conversation(
        name: 'Aanya, 25',
        match: 92,
        preview: "Can't wait to see you tonight at the…",
        time: '2m',
        unread: 2,
        progress: 0.9,
        progressColor: AppColors.online,
        status: '🎁 Gift unlocked!',
        statusColor: AppColors.claimedText,
        avatar: DemoAvatars.aanya,
        onTap: () => ChatDetailPage.push(context, avatarUrl: DemoAvatars.aanya),
      ),
      _Conversation(
        name: 'Jordan, 27',
        match: 88,
        preview: 'Typing…',
        previewItalicPink: true,
        time: 'Now',
        progress: 0.7,
        progressColor: AppColors.primary,
        status: '18/25 for Premium Rose 🌹',
        statusColor: AppColors.textSecondary,
        avatar: DemoAvatars.jordan,
      ),
      _Conversation(
        name: 'Marcus, 29',
        match: 75,
        preview: 'That sounds like an amazing hobby! Ho…',
        time: '1h',
        progress: 0.2,
        progressColor: AppColors.nopeRed,
        status: '5/25 - Deadline 14h ⏰',
        statusColor: AppColors.nopeRed,
        avatar: DemoAvatars.marcus,
      ),
      _Conversation(
        name: 'Elena, 23',
        match: 95,
        preview: "You: Hey! I'm heading over now.",
        time: '3h',
        progress: 0.85,
        progressColor: AppColors.primary,
        status: '22/25 for Silver Ring 💍',
        statusColor: AppColors.textSecondary,
        avatar: DemoAvatars.elena,
      ),
      _Conversation(
        name: 'Rohan, 26',
        match: 81,
        preview: '…',
        time: 'Yesterday',
        progress: 0.0,
        progressColor: AppColors.primary,
        status: '',
        statusColor: AppColors.textSecondary,
        avatar: DemoAvatars.rohan,
      ),
    ];
    return [
      for (final c in items)
        Padding(padding: const EdgeInsets.only(bottom: 10), child: c),
    ];
  }

  Widget _circle(IconData icon) {
    return Container(
      width: 40,
      height: 40,
      decoration: const BoxDecoration(
        color: AppColors.surface,
        shape: BoxShape.circle,
        boxShadow: [
          BoxShadow(
              color: Color(0x12000000), blurRadius: 8, offset: Offset(0, 2)),
        ],
      ),
      alignment: Alignment.center,
      child: Icon(icon, size: 20, color: AppColors.textPrimary),
    );
  }
}

enum _MatchBadge { newLabel, count, video, none }

class _NewMatchAvatar extends StatelessWidget {
  final _MatchBadge badge;
  final String name;
  final String url;

  const _NewMatchAvatar({
    required this.badge,
    required this.name,
    required this.url,
  });

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Stack(
          clipBehavior: Clip.none,
          children: [
            Container(
              padding: const EdgeInsets.all(2.5),
              decoration: const BoxDecoration(
                shape: BoxShape.circle,
                gradient: LinearGradient(
                  colors: [AppColors.primary, Color(0xFFF6A5BC)],
                ),
              ),
              child: ClipOval(
                child: AppNetworkImage(url: url, width: 58, height: 58),
              ),
            ),
            if (badge != _MatchBadge.none)
              Positioned(top: -2, right: -2, child: _badge()),
          ],
        ),
        const SizedBox(height: 6),
        Text(name, style: AppTextStyles.caption.copyWith(fontSize: 11.5)),
      ],
    );
  }

  Widget _badge() {
    switch (badge) {
      case _MatchBadge.newLabel:
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 6, vertical: 2),
          decoration: BoxDecoration(
            color: AppColors.primary,
            borderRadius: BorderRadius.circular(100),
            border: Border.all(color: AppColors.bg, width: 1.5),
          ),
          child: Text('NEW',
              style: AppTextStyles.caption.copyWith(
                  color: Colors.white,
                  fontSize: 8,
                  fontWeight: FontWeight.w800)),
        );
      case _MatchBadge.count:
        return Container(
          width: 20,
          height: 20,
          decoration: BoxDecoration(
            color: AppColors.replyAmber,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.bg, width: 1.5),
          ),
          alignment: Alignment.center,
          child: Text('11',
              style: AppTextStyles.caption.copyWith(
                  color: Colors.white,
                  fontSize: 9,
                  fontWeight: FontWeight.w800)),
        );
      case _MatchBadge.video:
        return Container(
          width: 22,
          height: 22,
          decoration: BoxDecoration(
            color: AppColors.primary,
            shape: BoxShape.circle,
            border: Border.all(color: AppColors.bg, width: 1.5),
          ),
          alignment: Alignment.center,
          child: const Icon(LucideIcons.video, size: 11, color: Colors.white),
        );
      case _MatchBadge.none:
        return const SizedBox.shrink();
    }
  }
}

class _Conversation extends StatelessWidget {
  final String name;
  final int match;
  final String preview;
  final bool previewItalicPink;
  final String time;
  final int unread;
  final double progress;
  final Color progressColor;
  final String status;
  final Color statusColor;
  final String avatar;
  final VoidCallback? onTap;

  const _Conversation({
    required this.name,
    required this.match,
    required this.preview,
    required this.time,
    required this.progress,
    required this.progressColor,
    required this.status,
    required this.statusColor,
    required this.avatar,
    this.unread = 0,
    this.previewItalicPink = false,
    this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(18),
      child: InkWell(
        onTap: onTap ?? () {}, // ripple feedback even for UI-only rows
        borderRadius: BorderRadius.circular(18),
        child: Padding(
          padding: const EdgeInsets.all(12),
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Stack(
                clipBehavior: Clip.none,
                children: [
                  ClipOval(
                    child: AppNetworkImage(url: avatar, width: 52, height: 52),
                  ),
                  const Positioned(
                    right: 0,
                    bottom: 0,
                    child: StatusDot(
                        size: 12, color: AppColors.online, ring: AppColors.surface),
                  ),
                ],
              ),
              const SizedBox(width: 12),
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Row(
                      children: [
                        Flexible(
                          child: Text(name,
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                              style: AppTextStyles.tileValue.copyWith(
                                  fontSize: 15, fontWeight: FontWeight.w800)),
                        ),
                        const SizedBox(width: 8),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 8, vertical: 3),
                          decoration: BoxDecoration(
                            color: AppColors.primarySoft,
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: Text('$match% Match',
                              style: AppTextStyles.caption.copyWith(
                                  color: AppColors.primary,
                                  fontSize: 10,
                                  fontWeight: FontWeight.w700)),
                        ),
                        const SizedBox(width: 8),
                        const Spacer(),
                        Text(time, style: AppTextStyles.caption),
                      ],
                    ),
                    const SizedBox(height: 5),
                    Row(
                      children: [
                        Expanded(
                          child: Text(
                            preview,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: AppTextStyles.body.copyWith(
                              fontSize: 13,
                              color: previewItalicPink
                                  ? AppColors.primary
                                  : AppColors.textSecondary,
                              fontStyle: previewItalicPink
                                  ? FontStyle.italic
                                  : FontStyle.normal,
                            ),
                          ),
                        ),
                        if (unread > 0) ...[
                          const SizedBox(width: 8),
                          Container(
                            width: 20,
                            height: 20,
                            decoration: const BoxDecoration(
                              color: AppColors.primary,
                              shape: BoxShape.circle,
                            ),
                            alignment: Alignment.center,
                            child: Text('$unread',
                                style: AppTextStyles.caption.copyWith(
                                    color: Colors.white,
                                    fontSize: 10,
                                    fontWeight: FontWeight.w800)),
                          ),
                        ],
                      ],
                    ),
                    if (status.isNotEmpty) ...[
                      const SizedBox(height: 8),
                      FlatProgressBar(value: progress, color: progressColor),
                      const SizedBox(height: 5),
                      Text(status,
                          style: AppTextStyles.caption.copyWith(
                              fontSize: 10.5,
                              color: statusColor,
                              fontWeight: FontWeight.w600)),
                    ],
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
