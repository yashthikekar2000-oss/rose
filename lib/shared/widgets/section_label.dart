import 'package:flutter/material.dart';

import '../../core/theme/app_text_styles.dart';

/// Caps, letter-spaced pink label that heads each profile section ("ABOUT").
class SectionLabel extends StatelessWidget {
  final String text;
  final EdgeInsetsGeometry padding;

  const SectionLabel(
    this.text, {
    super.key,
    this.padding = const EdgeInsets.only(bottom: 10),
  });

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: padding,
      child: Text(text.toUpperCase(), style: AppTextStyles.sectionLabel),
    );
  }
}
