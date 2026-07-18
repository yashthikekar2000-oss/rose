import 'package:flutter/material.dart';
import 'package:rose/core/icons/lucide_icons.dart';

import '../../../core/constants/demo_avatars.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import '../../../shared/widgets/app_network_image.dart';

/// Notifications screen pushed from the bell.
class NotificationsPage extends StatefulWidget {
  const NotificationsPage({super.key});

  static Future<void> push(BuildContext context) {
    return Navigator.of(context).push(
      MaterialPageRoute(builder: (_) => const NotificationsPage()),
    );
  }

  @override
  State<NotificationsPage> createState() => _NotificationsPageState();
}

class _NotificationsPageState extends State<NotificationsPage> {
  int _filter = 0;
  bool _allRead = false;
  static const _filters = ['All 56', 'Likes & roses', 'Matches', 'Gifts', 'Dates'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _header(),
            const SizedBox(height: 12),
            _filterChips(),
            const SizedBox(height: 16),
            Expanded(
              child: ListView(
                padding: const EdgeInsets.fromLTRB(16, 0, 16, 24),
                children: [
                  Text('TODAY', style: AppTextStyles.sectionLabel),
                  const SizedBox(height: 12),
                  ..._items(),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _header() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(12, 8, 16, 0),
      child: Row(
        children: [
          GestureDetector(
            onTap: () => Navigator.of(context).pop(),
            behavior: HitTestBehavior.opaque,
            child: Container(
              width: 40,
              height: 40,
              decoration: const BoxDecoration(
                color: AppColors.surface,
                shape: BoxShape.circle,
                boxShadow: [
                  BoxShadow(
                      color: Color(0x12000000),
                      blurRadius: 8,
                      offset: Offset(0, 2)),
                ],
              ),
              alignment: Alignment.center,
              child: const Icon(LucideIcons.chevronLeft,
                  size: 22, color: AppColors.textPrimary),
            ),
          ),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Notifications',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.screenTitle),
                Text('9 new updates',
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: AppTextStyles.caption.copyWith(fontSize: 11.5)),
              ],
            ),
          ),
          const SizedBox(width: 8),
          GestureDetector(
            onTap: () => setState(() => _allRead = true),
            behavior: HitTestBehavior.opaque,
            child: Padding(
              padding: const EdgeInsets.symmetric(horizontal: 4, vertical: 6),
              child: Text('Mark all read',
                  style: AppTextStyles.chip.copyWith(
                      color: AppColors.primary, fontWeight: FontWeight.w700)),
            ),
          ),
        ],
      ),
    );
  }

  Widget _filterChips() {
    return SizedBox(
      height: 40,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: const EdgeInsets.symmetric(horizontal: 16),
        itemCount: _filters.length,
        separatorBuilder: (_, __) => const SizedBox(width: 10),
        itemBuilder: (context, i) {
          final selected = i == _filter;
          // First chip is the dark charcoal "All 56" pill when selected.
          return GestureDetector(
            onTap: () => setState(() => _filter = i),
            behavior: HitTestBehavior.opaque,
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 9),
              decoration: BoxDecoration(
                color: selected
                    ? (i == 0 ? AppColors.textPrimary : AppColors.primary)
                    : AppColors.surface,
                borderRadius: BorderRadius.circular(100),
                border: selected
                    ? null
                    : Border.all(color: const Color(0x0F000000)),
              ),
              child: i == 0
                  ? Row(
                      mainAxisSize: MainAxisSize.min,
                      children: [
                        Text('All',
                            style: AppTextStyles.chip.copyWith(
                                color: selected
                                    ? Colors.white
                                    : AppColors.textPrimary)),
                        const SizedBox(width: 6),
                        Container(
                          padding: const EdgeInsets.symmetric(
                              horizontal: 7, vertical: 1),
                          decoration: BoxDecoration(
                            color: selected
                                ? Colors.white.withValues(alpha: 0.22)
                                : AppColors.primarySoft,
                            borderRadius: BorderRadius.circular(100),
                          ),
                          child: Text('56',
                              style: AppTextStyles.caption.copyWith(
                                  fontSize: 10.5,
                                  fontWeight: FontWeight.w800,
                                  color: selected
                                      ? Colors.white
                                      : AppColors.primary)),
                        ),
                      ],
                    )
                  : Text(
                      _filters[i],
                      style: AppTextStyles.chip.copyWith(
                        color: selected ? Colors.white : AppColors.textPrimary,
                      ),
                    ),
            ),
          );
        },
      ),
    );
  }

  List<Widget> _items() {
    final items = <_NotifData>[
      _NotifData(
        avatar: DemoAvatars.dev,
        badge: '🌹',
        title: 'Dev, 27 sent you a Rose',
        body: 'Your trekking photos sold me — let\'s swap trail stories.',
        italic: true,
        time: '12 min ago',
        action: 'View profile',
        unread: true,
      ),
      _NotifData(
        avatar: DemoAvatars.arjun,
        badge: '💬',
        title: 'Arjun, 28 complimented your About',
        body: 'Equally driven and equally curious — that line got me.',
        italic: true,
        time: '3 h ago',
      ),
      _NotifData(
        avatar: DemoAvatars.aanya,
        badgeIcon: LucideIcons.check,
        badgeColor: AppColors.online,
        title: "It's a match with Aanya, 25",
        body: 'You both liked each other. Say hello before the spark fades.',
        time: '40 min ago',
        action: 'Send a message',
        unread: true,
      ),
      _NotifData(
        avatar: DemoAvatars.elena,
        badge: '💬',
        title: 'Elena, 23 sent you a message',
        body: 'Haha okay that café pick was elite. When are you free?',
        italic: true,
        time: '1 h ago',
        unread: true,
      ),
      _NotifData(
        avatar: DemoAvatars.kabir,
        badge: '📅',
        badgeSquare: true,
        title: 'Kabir approved your date request',
        body: 'Coffee at Blue Tokai · Today, 7:00 PM · Koregaon Park',
        time: '2 h ago',
        action: 'Open chat',
        unread: true,
      ),
    ];
    return [
      for (final n in items)
        Padding(
          padding: const EdgeInsets.only(bottom: 10),
          child: _NotificationCard(data: n, allRead: _allRead),
        ),
    ];
  }
}

class _NotifData {
  final String avatar;
  final String? badge;
  final IconData? badgeIcon;
  final Color badgeColor;
  final bool badgeSquare;
  final String title;
  final String body;
  final bool italic;
  final String time;
  final String? action;
  final bool unread;

  _NotifData({
    required this.avatar,
    required this.title,
    required this.body,
    required this.time,
    this.badge,
    this.badgeIcon,
    this.badgeColor = AppColors.primary,
    this.badgeSquare = false,
    this.italic = false,
    this.action,
    this.unread = false,
  });
}

class _NotificationCard extends StatelessWidget {
  final _NotifData data;
  final bool allRead;

  const _NotificationCard({required this.data, this.allRead = false});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(18),
        boxShadow: const [
          BoxShadow(
              color: Color(0x0D000000), blurRadius: 12, offset: Offset(0, 4)),
        ],
      ),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _avatar(),
          const SizedBox(width: 12),
          Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(data.title,
                    style: AppTextStyles.tileValue
                        .copyWith(fontSize: 14, fontWeight: FontWeight.w800)),
                const SizedBox(height: 4),
                Text(
                  data.body,
                  style: AppTextStyles.body.copyWith(
                    fontSize: 12.5,
                    color: AppColors.textSecondary,
                    fontStyle:
                        data.italic ? FontStyle.italic : FontStyle.normal,
                  ),
                ),
                const SizedBox(height: 6),
                Text(data.time, style: AppTextStyles.caption),
                if (data.action != null) ...[
                  const SizedBox(height: 10),
                  Material(
                    color: AppColors.primary,
                    borderRadius: BorderRadius.circular(100),
                    child: InkWell(
                      onTap: () {},
                      borderRadius: BorderRadius.circular(100),
                      child: Container(
                        height: 34,
                        padding: const EdgeInsets.symmetric(horizontal: 18),
                        alignment: Alignment.center,
                        child: Text(data.action!,
                            style: AppTextStyles.chip.copyWith(
                                color: Colors.white,
                                fontWeight: FontWeight.w700)),
                      ),
                    ),
                  ),
                ],
              ],
            ),
          ),
          if (data.unread && !allRead)
            Container(
              width: 7,
              height: 7,
              margin: const EdgeInsets.only(top: 4, left: 6),
              decoration: const BoxDecoration(
                color: AppColors.primary,
                shape: BoxShape.circle,
              ),
            ),
        ],
      ),
    );
  }

  Widget _avatar() {
    return SizedBox(
      width: 48,
      height: 48,
      child: Stack(
        clipBehavior: Clip.none,
        children: [
          if (data.badgeSquare)
            Container(
              width: 48,
              height: 48,
              decoration: BoxDecoration(
                color: AppColors.replyAmber.withValues(alpha: 0.2),
                borderRadius: BorderRadius.circular(14),
              ),
              alignment: Alignment.center,
              child: const Icon(LucideIcons.calendar,
                  size: 22, color: AppColors.replyAmber),
            )
          else
            ClipOval(
              child: AppNetworkImage(url: data.avatar, width: 48, height: 48),
            ),
          Positioned(
            right: -2,
            bottom: -2,
            child: _badge(),
          ),
        ],
      ),
    );
  }

  Widget _badge() {
    if (data.badgeIcon != null) {
      return Container(
        width: 20,
        height: 20,
        decoration: BoxDecoration(
          color: data.badgeColor,
          shape: BoxShape.circle,
          border: Border.all(color: AppColors.surface, width: 2),
        ),
        alignment: Alignment.center,
        child: Icon(data.badgeIcon, size: 11, color: Colors.white),
      );
    }
    return Container(
      width: 22,
      height: 22,
      decoration: BoxDecoration(
        color: AppColors.surface,
        shape: BoxShape.circle,
        border: Border.all(color: AppColors.bg, width: 2),
        boxShadow: const [
          BoxShadow(color: Color(0x1A000000), blurRadius: 4),
        ],
      ),
      alignment: Alignment.center,
      child: Text(data.badge ?? '🌹', style: const TextStyle(fontSize: 12)),
    );
  }
}
