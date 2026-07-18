import 'package:equatable/equatable.dart';

/// Domain entity for a swipeable profile. Combines the real API fields with the
/// stable, derived values the UI needs.
class User extends Equatable {
  final String id;
  final String name;
  final int age;
  final String dobDate; // formatted "19 feb 1999"
  final String photoLarge;
  final String photoMedium;

  final String gender;
  final String city;
  final String state;
  final String country;
  final String nationality;
  final String email;
  final String phone;

  /// Local HD portrait shown on the card (gender-matched, stable per user) —
  /// the API only serves a blurry 128px thumbnail.
  final String cardPhoto;

  /// A second, different gender-matched HD portrait for the profile detail.
  final String detailPhoto;

  // Derived (stable per user)
  final int distanceKm;
  final bool online;
  final int matchPct;
  final int trustPct;
  final String replyTime;
  final String profession;
  final String height; // e.g. 5'4"
  final int heightCm;

  const User({
    required this.id,
    required this.name,
    required this.age,
    required this.dobDate,
    required this.photoLarge,
    required this.photoMedium,
    required this.gender,
    required this.city,
    required this.state,
    required this.country,
    required this.nationality,
    required this.email,
    required this.phone,
    required this.cardPhoto,
    required this.detailPhoto,
    required this.distanceKm,
    required this.online,
    required this.matchPct,
    required this.trustPct,
    required this.replyTime,
    required this.profession,
    required this.height,
    required this.heightCm,
  });

  @override
  List<Object?> get props => [id, name, age, cardPhoto];
}
