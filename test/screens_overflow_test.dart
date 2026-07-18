import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:google_fonts/google_fonts.dart';

import 'package:rose/core/theme/app_theme.dart';
import 'package:rose/features/admirers/presentation/admirers_page.dart';
import 'package:rose/features/chat/presentation/chat_detail_page.dart';
import 'package:rose/features/chat/presentation/messages_page.dart';
import 'package:rose/features/compliments/presentation/compliment_ideas_page.dart';
import 'package:rose/features/compliments/presentation/cubit/compliment_ideas_cubit.dart';
import 'package:rose/features/date_now/presentation/date_now_page.dart';
import 'package:rose/features/events/presentation/events_page.dart';
import 'package:rose/features/home/domain/entities/user.dart';
import 'package:rose/features/home/presentation/widgets/profile_card.dart';
import 'package:rose/features/home/presentation/widgets/profile_detail_sections.dart';
import 'package:rose/features/notifications/presentation/notifications_page.dart';

/// A stress-test user with an intentionally long name to probe horizontal overflow.
User _user({String name = 'Shraddhaanya'}) => User(
      id: 'test-uuid-123456',
      name: name,
      age: 22,
      dobDate: '19 feb 1999',
      photoLarge: '',
      photoMedium: '',
      gender: 'female',
      city: 'Pune',
      state: 'Maharashtra',
      country: 'India',
      nationality: 'IN',
      email: 't@t.com',
      phone: '000',
      cardPhoto: 'assets/images/hd/woman_1.jpg',
      detailPhoto: 'assets/images/hd/woman_2.jpg',
      distanceKm: 7,
      online: true,
      matchPct: 74,
      trustPct: 98,
      replyTime: '~5m',
      profession: 'Fashion Designer',
      height: "5'4\"",
      heightCm: 163,
    );

/// Pumps [child] and returns only the OVERFLOW-related errors (network-image
/// load failures in the test sandbox are expected and ignored).
Future<List<String>> _overflowErrors(WidgetTester tester, Widget child) async {
  final errors = <String>[];
  final prev = FlutterError.onError;
  FlutterError.onError = (details) => errors.add(details.toString());
  try {
    await tester.pumpWidget(MaterialApp(theme: AppTheme.light, home: child));
    // A few frames — do NOT settle (shimmer / network images animate forever).
    await tester.pump();
    await tester.pump(const Duration(milliseconds: 300));
  } finally {
    FlutterError.onError = prev;
  }
  // Drain anything the binding still holds so it does not fail teardown.
  for (Object? e = tester.takeException(); e != null; e = tester.takeException()) {
    errors.add(e.toString());
  }
  return errors
      .where((e) {
        final l = e.toLowerCase();
        return l.contains('overflow') || l.contains('renderflex');
      })
      .toList();
}

Future<void> _expectNoOverflow(WidgetTester tester, Widget child) async {
  final overflows = await _overflowErrors(tester, child);
  expect(overflows, isEmpty, reason: overflows.join('\n----\n'));
}

/// Same, but with a 1.3x system text scale.
Future<void> _expectNoOverflowScaled(WidgetTester tester, Widget child) async {
  await _expectNoOverflow(
    tester,
    MediaQuery(
      data: const MediaQueryData(textScaler: TextScaler.linear(1.3)),
      child: child,
    ),
  );
}

void main() {
  // Use fallback fonts offline so the test is deterministic and never hits the network.
  GoogleFonts.config.allowRuntimeFetching = false;

  // Simulate a small 360x640 device.
  setUp(() {
    final view = TestWidgetsFlutterBinding.ensureInitialized().platformDispatcher.views.first;
    view.physicalSize = const Size(360, 640);
    view.devicePixelRatio = 1.0;
  });

  tearDown(() {
    final view = TestWidgetsFlutterBinding.ensureInitialized().platformDispatcher.views.first;
    view.resetPhysicalSize();
    view.resetDevicePixelRatio();
  });

  testWidgets('ProfileCard renders with no overflow', (tester) async {
    await _expectNoOverflow(
      tester,
      Scaffold(body: SizedBox(width: 344, height: 560, child: ProfileCard(user: _user()))),
    );
  });

  testWidgets('ProfileDetailSections (full profile scroll) renders with no overflow',
      (tester) async {
    await _expectNoOverflow(
      tester,
      Scaffold(body: SingleChildScrollView(child: ProfileDetailSections(user: _user()))),
    );
  });

  testWidgets('DateNowPage renders with no overflow', (tester) async {
    await _expectNoOverflow(tester, const Scaffold(body: DateNowPage()));
  });

  testWidgets('MessagesPage renders with no overflow', (tester) async {
    await _expectNoOverflow(tester, const Scaffold(body: MessagesPage()));
  });

  testWidgets('NotificationsPage renders with no overflow', (tester) async {
    await _expectNoOverflow(tester, const NotificationsPage());
  });

  testWidgets('ChatDetailPage renders with no overflow', (tester) async {
    await _expectNoOverflow(tester, const ChatDetailPage(avatarUrl: ''));
  });

  testWidgets('ComplimentIdeasPage renders with no overflow', (tester) async {
    await _expectNoOverflow(
      tester,
      BlocProvider(
        create: (_) => ComplimentIdeasCubit(),
        child: const ComplimentIdeasPage(),
      ),
    );
  });

  testWidgets('Placeholder tabs render with no overflow', (tester) async {
    await _expectNoOverflow(tester, const Scaffold(body: AdmirersPage()));
    await _expectNoOverflow(tester, const Scaffold(body: EventsPage()));
  });

  // ── 1.3x font scale ────────────────────────────────────────────────
  testWidgets('ProfileCard: no overflow at 1.3x text scale', (tester) async {
    await _expectNoOverflowScaled(
      tester,
      Scaffold(body: SizedBox(width: 344, height: 560, child: ProfileCard(user: _user()))),
    );
  });

  testWidgets('DateNowPage: no overflow at 1.3x text scale', (tester) async {
    await _expectNoOverflowScaled(tester, const Scaffold(body: DateNowPage()));
  });

  testWidgets('MessagesPage: no overflow at 1.3x text scale', (tester) async {
    await _expectNoOverflowScaled(tester, const Scaffold(body: MessagesPage()));
  });

  testWidgets('ChatDetailPage: no overflow at 1.3x text scale', (tester) async {
    await _expectNoOverflowScaled(tester, const ChatDetailPage(avatarUrl: ''));
  });
}
