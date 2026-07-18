import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:rose/app.dart';
import 'package:rose/core/di/injector.dart';
import 'package:rose/features/home/domain/entities/user.dart';
import 'package:rose/features/home/domain/repositories/user_repository.dart';
import 'package:rose/features/home/domain/usecases/get_users.dart';
import 'package:rose/features/home/presentation/bloc/home_bloc.dart';

User _u(int i) => User(
      id: 'u$i',
      name: 'Tester$i',
      age: 20 + i,
      dobDate: '1 jan 1999',
      photoLarge: '',
      photoMedium: '',
      gender: i.isEven ? 'female' : 'male',
      city: 'Pune',
      state: 'MH',
      country: 'IN',
      nationality: 'IN',
      email: '',
      phone: '',
      cardPhoto: i.isEven ? 'assets/images/hd/woman_1.jpg' : 'assets/images/hd/man_1.jpg',
      detailPhoto: i.isEven ? 'assets/images/hd/woman_2.jpg' : 'assets/images/hd/man_2.jpg',
      distanceKm: 3,
      online: true,
      matchPct: 80,
      trustPct: 95,
      replyTime: '~5m',
      profession: 'Designer',
      height: "5'6\"",
      heightCm: 168,
    );

class _FakeRepo implements UserRepository {
  @override
  Future<List<User>> getUsers({int count = 20}) async =>
      List.generate(5, _u);
}

Future<void> _boot(WidgetTester tester) async {
  await tester.pumpWidget(const RoseApp());
  // Let the (instant) fake fetch resolve; avoid pumpAndSettle (shimmer loops).
  for (var i = 0; i < 6; i++) {
    await tester.pump(const Duration(milliseconds: 120));
  }
}

void main() {
  GoogleFonts.config.allowRuntimeFetching = false;

  setUp(() async {
    await sl.reset();
    sl.registerLazySingleton<GetUsers>(() => GetUsers(_FakeRepo()));
    sl.registerFactory<HomeBloc>(() => HomeBloc(sl<GetUsers>()));
  });

  tearDown(() async => sl.reset());

  testWidgets('app boots: shell + all 5 tab screens build, Home loads a card',
      (tester) async {
    await _boot(tester);
    // No build exception on any of the 5 IndexedStack children.
    expect(tester.takeException(), isNull);
    // Home finished loading — the first card's name is on screen.
    expect(find.text('Tester0'), findsOneWidget);
    // Nav labels present (Home/Date Now/Admirers/Chat/Events).
    expect(find.text('Date Now'), findsWidgets);
    expect(find.text('Events'), findsWidgets);
  });

  testWidgets('bottom nav: tapping every tab switches with no crash',
      (tester) async {
    await _boot(tester);
    for (final label in ['Date Now', 'Admirers', 'Chat', 'Events', 'Home']) {
      await tester.tap(find.text(label).last);
      await tester.pump();
      await tester.pump(const Duration(milliseconds: 200));
      expect(tester.takeException(), isNull, reason: 'switching to $label threw');
    }
  });

  testWidgets('static screens render their signature content', (tester) async {
    await _boot(tester);
    // IndexedStack keeps inactive tabs built but Offstage, so skipOffstage:false.
    expect(find.text('Messages', skipOffstage: false), findsOneWidget); // Chat
    expect(find.text('My Plans', skipOffstage: false), findsOneWidget); // Date Now
    expect(find.text('Pasta & Honest Chats', skipOffstage: false),
        findsOneWidget); // Date Now event
    expect(find.textContaining('admirers', skipOffstage: false),
        findsWidgets); // Admirers empty state
  });
}
