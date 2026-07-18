part of 'home_bloc.dart';

enum SwipeDir { none, left, right }

sealed class HomeState extends Equatable {
  const HomeState();

  @override
  List<Object?> get props => [];
}

class HomeInitial extends HomeState {
  const HomeInitial();
}

class HomeLoading extends HomeState {
  const HomeLoading();
}

class HomeLoaded extends HomeState {
  final List<User> users;
  final int deckIndex;

  /// The last committed swipe — lets the deck play the matching exit animation.
  final SwipeDir lastSwipe;

  /// Monotonic counter bumped on every refresh so the pull-to-refresh future
  /// always sees a fresh state (even when a failed refresh keeps the deck).
  final int refreshId;

  const HomeLoaded({
    required this.users,
    this.deckIndex = 0,
    this.lastSwipe = SwipeDir.none,
    this.refreshId = 0,
  });

  bool get isDeckEmpty => deckIndex >= users.length;
  bool get canUndo => deckIndex > 0;

  User? get currentUser =>
      isDeckEmpty ? null : users[deckIndex];
  User? get nextUser =>
      deckIndex + 1 < users.length ? users[deckIndex + 1] : null;

  HomeLoaded copyWith({
    List<User>? users,
    int? deckIndex,
    SwipeDir? lastSwipe,
    int? refreshId,
  }) {
    return HomeLoaded(
      users: users ?? this.users,
      deckIndex: deckIndex ?? this.deckIndex,
      lastSwipe: lastSwipe ?? this.lastSwipe,
      refreshId: refreshId ?? this.refreshId,
    );
  }

  @override
  List<Object?> get props => [users, deckIndex, lastSwipe, refreshId];
}

class HomeError extends HomeState {
  final String message;

  const HomeError(this.message);

  @override
  List<Object?> get props => [message];
}
