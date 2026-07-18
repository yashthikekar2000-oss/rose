import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';

import 'package:rose/core/theme/app_colors.dart';
import 'package:rose/shared/widgets/pill_button.dart';
import 'package:rose/shared/widgets/stat_chip.dart';

void main() {
  testWidgets('StatChip renders its text', (tester) async {
    await tester.pumpWidget(
      const MaterialApp(
        home: Scaffold(
          body: Center(
            child: StatChip(
              text: '74% Match',
              dotColor: AppColors.matchBlue,
              background: AppColors.chipOnPhoto,
              textColor: Colors.white,
            ),
          ),
        ),
      ),
    );

    expect(find.text('74% Match'), findsOneWidget);
  });

  testWidgets('Disabled PillButton does not fire onTap', (tester) async {
    var tapped = false;
    await tester.pumpWidget(
      MaterialApp(
        home: Scaffold(
          body: PillButton(
            label: 'Send Compliment',
            variant: PillButtonVariant.disabled,
            onTap: () => tapped = true,
          ),
        ),
      ),
    );

    await tester.tap(find.text('Send Compliment'));
    expect(tapped, isFalse);
  });
}
