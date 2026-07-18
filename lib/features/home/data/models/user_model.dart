import 'package:intl/intl.dart';

import '../../../../core/constants/assets.dart';
import '../../domain/entities/user.dart';

/// Full, defensive model of the randomuser.me JSON. Never crashes on missing
/// or oddly-typed fields (e.g. postcode is int OR string).
class UserModel {
  final String uuid;
  final String first;
  final int age;
  final String dobRaw;
  final String pictureLarge;
  final String pictureMedium;
  final String gender;
  final String city;
  final String state;
  final String country;
  final String nat;
  final String email;
  final String phone;

  /// postcode is an int OR a string in the randomuser payload — stored as
  /// String defensively so neither shape throws.
  final String postcode;

  const UserModel({
    required this.uuid,
    required this.first,
    required this.age,
    required this.dobRaw,
    required this.pictureLarge,
    required this.pictureMedium,
    required this.gender,
    required this.city,
    required this.state,
    required this.country,
    required this.nat,
    required this.email,
    required this.phone,
    required this.postcode,
  });

  static String _str(dynamic v, [String fallback = '']) =>
      v == null ? fallback : v.toString();

  static int _int(dynamic v, [int fallback = 0]) {
    if (v is int) return v;
    if (v is num) return v.toInt();
    return int.tryParse(v?.toString() ?? '') ?? fallback;
  }

  factory UserModel.fromJson(Map<String, dynamic> json) {
    final name = (json['name'] as Map?) ?? const {};
    final location = (json['location'] as Map?) ?? const {};
    final login = (json['login'] as Map?) ?? const {};
    final dob = (json['dob'] as Map?) ?? const {};
    final picture = (json['picture'] as Map?) ?? const {};

    return UserModel(
      uuid: _str(login['uuid'], _str(json['email'])),
      first: _str(name['first'], 'Rose'),
      age: _int(dob['age'], 24),
      dobRaw: _str(dob['date']),
      pictureLarge: _str(picture['large']),
      pictureMedium: _str(picture['medium'], _str(picture['large'])),
      gender: _str(json['gender']),
      city: _str(location['city'], 'Pune'),
      state: _str(location['state'], 'Maharashtra'),
      country: _str(location['country'], 'India'),
      nat: _str(json['nat']),
      email: _str(json['email']),
      phone: _str(json['phone']),
      postcode: _str(location['postcode']),
    );
  }

  // ── Derived, stable-per-user template data ──────────────

  static const List<String> _professions = [
    'Fashion Designer',
    'Product Designer',
    'Content Creator',
    'UX Researcher',
    'Architect',
    'Photographer',
    'Marketing Lead',
    'Illustrator',
  ];

  static const List<String> _replyTimes = ['~3m', '~5m', '~10m'];

  int _stableHash() {
    // Positive, stable hash independent of the runtime hashCode salt.
    var h = 0;
    final s = uuid.isEmpty ? '$first$age' : uuid;
    for (final code in s.codeUnits) {
      h = (h * 31 + code) & 0x7fffffff;
    }
    return h;
  }

  String _formatDob() {
    final parsed = DateTime.tryParse(dobRaw);
    if (parsed == null) return '';
    // "19 feb 1999"
    return DateFormat('d MMM yyyy').format(parsed).toLowerCase();
  }

  User toEntity(int index) {
    final h = _stableHash();
    final heightCm = 152 + (h % 34); // 152–185 cm
    final totalInches = (heightCm / 2.54).round();
    final feet = totalInches ~/ 12;
    final inches = totalInches % 12;

    return User(
      id: uuid,
      name: first,
      age: age,
      dobDate: _formatDob(),
      photoLarge: pictureLarge,
      photoMedium: pictureMedium,
      gender: gender,
      city: city,
      state: state,
      country: country,
      nationality: nat,
      email: email,
      phone: phone,
      cardPhoto: Assets.portraitFor(gender, uuid),
      detailPhoto: Assets.portraitFor(gender, '${uuid}b'),
      distanceKm: (index % 12) + 2,
      online: index % 3 != 0,
      matchPct: 70 + (h % 30), // 70–99
      trustPct: 90 + ((h >> 3) % 10), // 90–99
      replyTime: _replyTimes[index % _replyTimes.length],
      profession: _professions[index % _professions.length],
      height: "$feet'$inches\"",
      heightCm: heightCm,
    );
  }
}
