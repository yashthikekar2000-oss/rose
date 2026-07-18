import 'package:flutter/material.dart';

/// Exact palette sampled from the design reference.
class AppColors {
  AppColors._();

  // Brand
  static const primary = Color(0xFFE7597A); // rose pink — buttons, active tab, links
  static const primaryDark = Color(0xFFD94F70); // pressed / gradient end
  static const primaryPale = Color(0xFFF6C9D6); // disabled Send button
  static const primarySoft = Color(0xFFFDE7EE); // selected pill bg, toggles

  // Surfaces
  static const bg = Color(0xFFF4EDE6); // cream page background
  static const bgSheet = Color(0xFFFBF6F3); // bottom-sheet background
  static const surface = Colors.white; // cards, tiles, nav bar
  static const scrimCard = Color(0xFF10131C); // dark gradient over card photos

  // Text
  static const textPrimary = Color(0xFF262528);
  static const textSecondary = Color(0xFF8A8891);
  static const textOnPhoto = Colors.white;
  static const sectionLabel = Color(0xFFE0708A); // caps section labels

  // Semantic
  static const online = Color(0xFF2ECC71); // online dots
  static const matchBlue = Color(0xFF4D9FFF); // dot in "74% Match"
  static const trustGreen = Color(0xFF34C77B); // dot in "98% Trust"
  static const replyAmber = Color(0xFFFFB020); // dot in "~5m Reply"
  static const chipOnPhoto = Color(0xCC394255); // translucent slate chips on photos
  static const likeGreen = Color(0xFF3DBE7B); // LIKE stamp
  static const nopeRed = Color(0xFFF0446C); // NOPE stamp
  static const claimedMint = Color(0xFFDFF5E7); // CLAIMED chip bg
  static const claimedText = Color(0xFF2E9E5B);
  static const liveMint = Color(0xFFCBFFE8); // "Live ·" chip on Date Now card
  static const liveText = Color(0xFF1E9E63);
  static const snackDark = Color(0xFF22252B); // toast / snackbar background
  static const goalPink = Color(0xFFEA587A); // DATING GOAL banner
  static const coinAmber = Color(0xFFE8A62B); // coins text

  // Dividers / hairlines
  static const divider = Color(0x14000000);
  static const cardShadow = Color(0x14000000);

  // Gradients
  static const ideasHeader = LinearGradient(
    begin: Alignment.topLeft,
    end: Alignment.bottomRight,
    colors: [Color(0xFFEDE7FF), Color(0xFFFBE4EF)],
  );

  static const progressBar = LinearGradient(
    colors: [Color(0xFFE7597A), Color(0xFFF6A5BC)],
  );

  /// Vertical scrim laid over the bottom of profile / event photos.
  static const photoScrim = LinearGradient(
    begin: Alignment.topCenter,
    end: Alignment.bottomCenter,
    colors: [Colors.transparent, Color(0xEB10131C)],
    stops: [0.55, 1.0],
  );
}
