import 'package:flutter_test/flutter_test.dart';

import 'package:rose/features/home/domain/entities/user.dart';
import 'package:rose/features/home/domain/repositories/user_repository.dart';
import 'package:rose/features/home/domain/usecases/get_users.dart';
import 'package:rose/features/home/presentation/bloc/home_bloc.dart';

User _u(String id) => User(
      id: id,
      name: 'User $id',
      age: 25,
      dobDate: '1 jan 1999',
      photoLarge: '',
      photoMedium: '',
      gender: 'male',
      city: 'Pune',
      state: 'MH',
      country: 'IN',
      nationality: 'IN',
      email: '',
      phone: '',
      cardPhoto: 'assets/images/hd/man_1.jpg',
      detailPhoto: 'assets/images/hd/man_2.jpg',
      distanceKm: 3,
      online: true,
      matchPct: 80,
      trustPct: 95,
      replyTime: '~5m',
      profession: 'Designer',
      height: "5'5\"",
      heightCm: 165,
    );

class _FakeRepo implements UserRepository {
  @override
  Future<List<User>> getUsers({int count = 20}) async =>
      [_u('a'), _u('b'), _u('c')];
}

void main() {
  late HomeBloc bloc;

  setUp(() => bloc = HomeBloc(GetUsers(_FakeRepo())));
  tearDown(() => bloc.close());

  test('FetchUsers emits Loading then Loaded at deckIndex 0', () async {
    bloc.add(const FetchUsers());
    final loaded =
        await bloc.stream.firstWhere((s) => s is HomeLoaded) as HomeLoaded;
    expect(loaded.deckIndex, 0);
    expect(loaded.users.length, 3);
    expect(loaded.canUndo, isFalse);
  });

  test('Swipe advances the deck; undo steps back', () async {
    bloc.add(const FetchUsers());
    await bloc.stream.firstWhere((s) => s is HomeLoaded);

    bloc.add(const SwipeRight());
    await bloc.stream.first;
    expect((bloc.state as HomeLoaded).deckIndex, 1);
    expect((bloc.state as HomeLoaded).canUndo, isTrue);

    bloc.add(const UndoSwipe());
    await bloc.stream.first;
    expect((bloc.state as HomeLoaded).deckIndex, 0);
  });

  test('Swiping the whole deck reaches the empty state', () async {
    bloc.add(const FetchUsers());
    await bloc.stream.firstWhere((s) => s is HomeLoaded);

    for (var i = 0; i < 3; i++) {
      bloc.add(const SwipeLeft());
      await bloc.stream.first;
    }
    expect((bloc.state as HomeLoaded).isDeckEmpty, isTrue);
  });

  test('Undo does nothing at the start of the deck', () async {
    bloc.add(const FetchUsers());
    await bloc.stream.firstWhere((s) => s is HomeLoaded);

    // No emission expected; state stays at index 0.
    bloc.add(const UndoSwipe());
    await Future<void>.delayed(const Duration(milliseconds: 20));
    expect((bloc.state as HomeLoaded).deckIndex, 0);
  });

  test('RefreshUsers bumps refreshId so the pull-to-refresh future can resolve',
      () async {
    bloc.add(const FetchUsers());
    final first =
        await bloc.stream.firstWhere((s) => s is HomeLoaded) as HomeLoaded;
    final expectedId = first.refreshId + 1;

    bloc.add(const RefreshUsers());
    final refreshed = await bloc.stream.firstWhere(
        (s) => s is HomeLoaded && s.refreshId == expectedId) as HomeLoaded;
    expect(refreshed.refreshId, expectedId);
    expect(refreshed.deckIndex, 0);
  });
}
