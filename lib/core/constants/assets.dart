/// Bundled image asset paths.
class Assets {
  Assets._();

  static const _base = 'assets/images';

  static const videoIntroThumb = '$_base/video_intro_thumbnail.png';

  // HD photos bundled from Unsplash (Unsplash license) — sharp, offline-ready.
  static const _hd = '$_base/hd';
  static const hdCoffee = '$_hd/coffee.jpg';
  static const hdPasta = '$_hd/pasta.jpg';
  static const hdTrek = '$_hd/trek.jpg';

  /// Gendered HD face pools — the swipe-card photo is picked from these (the
  /// randomuser API only serves a blurry 128px thumbnail, so we render a sharp
  /// local portrait matched to the user's gender instead).
  static const List<String> womanPortraits = [
    '$_hd/woman_1.jpg',
    '$_hd/woman_2.jpg',
    '$_hd/woman_3.jpg',
    '$_hd/woman_4.jpg',
    '$_hd/woman_5.jpg',
    '$_hd/woman_6.jpg',
  ];

  static const List<String> manPortraits = [
    '$_hd/man_1.jpg',
    '$_hd/man_2.jpg',
    '$_hd/man_3.jpg',
    '$_hd/man_4.jpg',
    '$_hd/man_5.jpg',
    '$_hd/man_6.jpg',
  ];

  static const List<String> allPortraits = [...womanPortraits, ...manPortraits];

  static String _pick(List<String> pool, String seed) {
    var h = 0;
    for (final c in seed.codeUnits) {
      h = (h * 31 + c) & 0x7fffffff;
    }
    return pool[h % pool.length];
  }

  /// A stable HD portrait matched to [gender] ('female' / 'male'), seeded by the
  /// user id so the same user always maps to the same face.
  static String portraitFor(String gender, String seed) {
    final g = gender.toLowerCase();
    final pool = g == 'female'
        ? womanPortraits
        : g == 'male'
            ? manPortraits
            : allPortraits;
    return _pick(pool, seed);
  }

  /// Gender-agnostic pick used as the network-image fallback.
  static String fallbackPortrait(String seed) => _pick(allPortraits, seed);
}
