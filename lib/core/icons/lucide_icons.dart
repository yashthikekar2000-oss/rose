import 'package:flutter/widgets.dart';

/// Drop-in Lucide icon set.
///
/// The `lucide_icons` pub package can't be compiled against newer Flutter
/// (its `LucideIconData extends IconData`, and `IconData` is now a `final`
/// class). We bundle the same `lucide.ttf` font ourselves and expose plain
/// [IconData] constants with identical code points, so `LucideIcons.<name>`
/// keeps working unchanged — only the import path differs.
class LucideIcons {
  LucideIcons._();

  static const String _family = 'Lucide';

  static const IconData activity = IconData(0xf101, fontFamily: _family);
  static const IconData bell = IconData(0xf19c, fontFamily: _family);
  static const IconData briefcase = IconData(0xf1c9, fontFamily: _family);
  static const IconData cake = IconData(0xf1cf, fontFamily: _family);
  static const IconData calendar = IconData(0xf1d2, fontFamily: _family);
  static const IconData cat = IconData(0xf1ed, fontFamily: _family);
  static const IconData check = IconData(0xf1ee, fontFamily: _family);
  static const IconData checkCircle = IconData(0xf1f0, fontFamily: _family);
  static const IconData chevronLeft = IconData(0xf1f9, fontFamily: _family);
  static const IconData cigaretteOff = IconData(0xf20a, fontFamily: _family);
  static const IconData clock = IconData(0xf221, fontFamily: _family);
  static const IconData flag = IconData(0xf2e5, fontFamily: _family);
  static const IconData flame = IconData(0xf2e9, fontFamily: _family);
  static const IconData graduationCap = IconData(0xf33e, fontFamily: _family);
  static const IconData heart = IconData(0xf354, fontFamily: _family);
  static const IconData home = IconData(0xf35e, fontFamily: _family);
  static const IconData image = IconData(0xf365, fontFamily: _family);
  static const IconData languages = IconData(0xf381, fontFamily: _family);
  static const IconData mapPin = IconData(0xf3c0, fontFamily: _family);
  static const IconData menu = IconData(0xf3ca, fontFamily: _family);
  static const IconData messageCircle = IconData(0xf3cd, fontFamily: _family);
  static const IconData mic = IconData(0xf3d2, fontFamily: _family);
  static const IconData moon = IconData(0xf3eb, fontFamily: _family);
  static const IconData moreVertical = IconData(0xf3ee, fontFamily: _family);
  static const IconData phone = IconData(0xf440, fontFamily: _family);
  static const IconData plane = IconData(0xf454, fontFamily: _family);
  static const IconData playCircle = IconData(0xf458, fontFamily: _family);
  static const IconData plus = IconData(0xf45e, fontFamily: _family);
  static const IconData rotateCcw = IconData(0xf491, fontFamily: _family);
  static const IconData ruler = IconData(0xf496, fontFamily: _family);
  static const IconData search = IconData(0xf4ad, fontFamily: _family);
  static const IconData send = IconData(0xf4b2, fontFamily: _family);
  static const IconData settings = IconData(0xf4b9, fontFamily: _family);
  static const IconData slidersHorizontal =
      IconData(0xf4dc, fontFamily: _family);
  static const IconData sparkle = IconData(0xf4e7, fontFamily: _family);
  static const IconData sparkles = IconData(0xf4e8, fontFamily: _family);
  static const IconData trendingUp = IconData(0xf54c, fontFamily: _family);
  static const IconData users = IconData(0xf574, fontFamily: _family);
  static const IconData utensils = IconData(0xf576, fontFamily: _family);
  static const IconData video = IconData(0xf57e, fontFamily: _family);
  static const IconData wine = IconData(0xf599, fontFamily: _family);
  static const IconData zap = IconData(0xf5a3, fontFamily: _family);
}
