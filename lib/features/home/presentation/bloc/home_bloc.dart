import 'package:equatable/equatable.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/network/api_exception.dart';
import '../../domain/entities/user.dart';
import '../../domain/usecases/get_users.dart';

part 'home_event.dart';
part 'home_state.dart';

class HomeBloc extends Bloc<HomeEvent, HomeState> {
  final GetUsers getUsers;

  HomeBloc(this.getUsers) : super(const HomeInitial()) {
    on<FetchUsers>(_onFetch);
    on<RefreshUsers>(_onRefresh);
    on<SwipeLeft>(_onSwipeLeft);
    on<SwipeRight>(_onSwipeRight);
    on<UndoSwipe>(_onUndo);
  }

  Future<void> _onFetch(FetchUsers event, Emitter<HomeState> emit) async {
    emit(const HomeLoading());
    try {
      final users = await getUsers();
      emit(HomeLoaded(users: users, deckIndex: 0));
    } on ApiException catch (e) {
      emit(HomeError(e.friendlyMessage));
    } catch (e) {
      emit(const HomeError('Something went wrong. Please try again.'));
    }
  }

  Future<void> _onRefresh(RefreshUsers event, Emitter<HomeState> emit) async {
    // Silent reload — keep whatever is on screen until new data arrives.
    final prev = state;
    final nextId = prev is HomeLoaded ? prev.refreshId + 1 : 0;
    try {
      final users = await getUsers();
      emit(HomeLoaded(users: users, deckIndex: 0, refreshId: nextId));
    } on ApiException catch (e) {
      if (prev is HomeLoaded) {
        // Keep the current deck but still signal completion via refreshId.
        emit(prev.copyWith(refreshId: nextId));
      } else {
        emit(HomeError(e.friendlyMessage));
      }
    } catch (_) {
      if (prev is HomeLoaded) {
        emit(prev.copyWith(refreshId: nextId));
      } else {
        emit(const HomeError('Something went wrong. Please try again.'));
      }
    }
  }

  void _advance(SwipeDir dir, Emitter<HomeState> emit) {
    final s = state;
    if (s is! HomeLoaded || s.isDeckEmpty) return;
    emit(s.copyWith(deckIndex: s.deckIndex + 1, lastSwipe: dir));
  }

  void _onSwipeLeft(SwipeLeft event, Emitter<HomeState> emit) =>
      _advance(SwipeDir.left, emit);

  void _onSwipeRight(SwipeRight event, Emitter<HomeState> emit) =>
      _advance(SwipeDir.right, emit);

  void _onUndo(UndoSwipe event, Emitter<HomeState> emit) {
    final s = state;
    if (s is! HomeLoaded || !s.canUndo) return;
    emit(s.copyWith(deckIndex: s.deckIndex - 1, lastSwipe: SwipeDir.none));
  }
}
