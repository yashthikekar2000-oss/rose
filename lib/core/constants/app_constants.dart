import 'package:flutter/widgets.dart';

/// Shared spacing, radii, durations.
class AppConstants {
  AppConstants._();

  // Spacing
  static const double screenPadding = 16;
  static const double sectionGap = 22;

  // Radii
  static const double cardPhotoRadius = 28;
  static const double listCardRadius = 20;
  static const double sheetRadius = 28;
  static const double chatBubbleRadius = 18;
  static const double buttonRadius = 26;
  static const double pillRadius = 100;
  static const double fieldRadius = 16;

  // Sizes
  static const double buttonHeight = 52;
  static const double bottomNavHeight = 64;
  static const double circleButton = 44;

  // Shadows
  static const List<BoxShadow> cardShadow = [
    BoxShadow(
      color: Color(0x14000000),
      blurRadius: 24,
      offset: Offset(0, 8),
    ),
  ];

  static const List<BoxShadow> softShadow = [
    BoxShadow(
      color: Color(0x12000000),
      blurRadius: 12,
      offset: Offset(0, 4),
    ),
  ];

  // Durations
  static const Duration flyOut = Duration(milliseconds: 250);
  static const Duration springBack = Duration(milliseconds: 300);
  static const Duration nextCardRise = Duration(milliseconds: 200);
  static const Duration undo = Duration(milliseconds: 300);
  static const Duration colorTween = Duration(milliseconds: 150);
  static const Duration progressAnim = Duration(milliseconds: 600);
  static const Duration shimmer = Duration(milliseconds: 1200);

  // API
  static const String usersEndpoint = 'https://randomuser.me/api/?results=20';
  static const int usersPerFetch = 20;
}
