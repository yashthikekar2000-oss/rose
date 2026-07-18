part of 'home_bloc.dart';

sealed class HomeEvent extends Equatable {
  const HomeEvent();

  @override
  List<Object?> get props => [];
}

/// Initial load — shows the shimmer skeleton.
class FetchUsers extends HomeEvent {
  const FetchUsers();
}

/// Pull-to-refresh / refill deck — reloads silently, keeps current UI.
class RefreshUsers extends HomeEvent {
  const RefreshUsers();
}

class SwipeLeft extends HomeEvent {
  const SwipeLeft();
}

class SwipeRight extends HomeEvent {
  const SwipeRight();
}

class UndoSwipe extends HomeEvent {
  const UndoSwipe();
}
