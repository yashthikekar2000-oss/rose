import 'package:flutter_test/flutter_test.dart';

import 'package:rose/features/home/data/models/user_model.dart';

Map<String, dynamic> _sample({dynamic postcode = 97278, bool full = true}) => {
      'gender': 'male',
      'name': {'first': 'Adrian', 'last': 'K'},
      'location': {
        'city': 'Mackay',
        'state': 'Queensland',
        'country': 'Australia',
        'postcode': postcode,
        if (full) 'timezone': {'offset': '+9:30'},
      },
      'email': 'a@b.com',
      'login': {'uuid': 'uuid-123'},
      'dob': {'date': '1978-05-19T12:00:00.000Z', 'age': 47},
      'phone': '00-000',
      'picture': {'large': 'https://x/l.jpg', 'medium': 'https://x/m.jpg'},
      'nat': 'AU',
    };

void main() {
  group('UserModel.fromJson', () {
    test('parses a full sample user', () {
      final m = UserModel.fromJson(_sample());
      expect(m.first, 'Adrian');
      expect(m.age, 47);
      expect(m.gender, 'male');
      expect(m.city, 'Mackay');
      expect(m.pictureLarge, 'https://x/l.jpg');
    });

    test('postcode as int is stored as String', () {
      expect(UserModel.fromJson(_sample(postcode: 97278)).postcode, '97278');
    });

    test('postcode as string is stored as String', () {
      expect(UserModel.fromJson(_sample(postcode: '5483 HC')).postcode, '5483 HC');
    });

    test('missing optional fields fall back without throwing', () {
      final json = _sample(full: false);
      (json['location'] as Map).remove('city');
      expect(() => UserModel.fromJson(json), returnsNormally);
    });

    test('null id/value and empty maps do not throw', () {
      final m = UserModel.fromJson({
        'name': {'first': null},
        'location': {'postcode': null},
        'dob': {'age': null},
        'id': {'name': '', 'value': null},
      });
      expect(m.first, 'Rose'); // default
      expect(m.postcode, '');
      expect(m.age, 24); // default
    });

    test('dob formats to "d MMM yyyy" lowercase', () {
      final u = UserModel.fromJson(_sample()).toEntity(0);
      expect(u.dobDate, '19 may 1978');
    });

    test('derived matchPct is stable and within 70..99', () {
      final u = UserModel.fromJson(_sample()).toEntity(0);
      final u2 = UserModel.fromJson(_sample()).toEntity(0);
      expect(u.matchPct, u2.matchPct);
      expect(u.matchPct, inInclusiveRange(70, 99));
    });

    test('card photo is a gender-matched local HD asset', () {
      final u = UserModel.fromJson(_sample()).toEntity(0);
      expect(u.cardPhoto, contains('/man_'));
    });
  });
}
