import 'package:flutter/material.dart';

import '../../../core/theme/app_text_styles.dart';
import '../../../shared/widgets/error_view.dart';

/// Placeholder tab.
class EventsPage extends StatelessWidget {
  const EventsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: Text('Events', style: AppTextStyles.pageTitle),
          ),
          const Expanded(
            child: EmptyState(
              emoji: '🎪',
              title: 'No events just yet',
              subtitle:
                  'Curated singles mixers and date nights near you are coming soon.',
            ),
          ),
        ],
      ),
    );
  }
}
