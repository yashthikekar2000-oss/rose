import 'package:flutter/material.dart';

import '../../../core/theme/app_text_styles.dart';
import '../../../shared/widgets/error_view.dart';

/// Placeholder tab.
class AdmirersPage extends StatelessWidget {
  const AdmirersPage({super.key});

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.fromLTRB(16, 8, 16, 0),
            child: Text('Admirers', style: AppTextStyles.pageTitle),
          ),
          const Expanded(
            child: EmptyState(
              emoji: '💌',
              title: 'Your admirers are on the way',
              subtitle:
                  'People who liked and complimented you will show up here soon.',
            ),
          ),
        ],
      ),
    );
  }
}
