import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/demo_avatars.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../shared/widgets/app_snackbar.dart';
import '../../../../shared/widgets/error_view.dart';
import '../../../../shared/widgets/pill_button.dart';
import '../../../../shared/widgets/shimmer_card.dart';
import '../../../chat/presentation/chat_detail_page.dart';
import '../../../notifications/presentation/notifications_page.dart';
import '../bloc/home_bloc.dart';
import '../widgets/compliment_sheet.dart';
import '../widgets/home_top_bar.dart';
import '../widgets/profile_detail_sections.dart';
import '../widgets/swipe_card_stack.dart';

/// Home tab: pinned top bar + one scroll (swipe card → profile detail), with
/// loading / error / empty states and pull-to-refresh.
class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  // Guards against rapid double-taps opening two sheets / two pushes.
  bool _sheetOpen = false;
  bool _openingNotifs = false;

  @override
  void initState() {
    super.initState();
    context.read<HomeBloc>().add(const FetchUsers());
  }

  Future<void> _openNotifications() async {
    if (_openingNotifs) return;
    _openingNotifs = true;
    await NotificationsPage.push(context);
    if (mounted) _openingNotifs = false;
  }

  Future<void> _openComplimentSheet() async {
    if (_sheetOpen) return;
    _sheetOpen = true;
    final result = await ComplimentSheet.show(context);
    _sheetOpen = false;
    if (!mounted) return;
    if (result == ComplimentResult.send) {
      AppSnackbar.show(
        context,
        '🌹 Rose + 💬 Comment sent! ✨ Opening chat…',
        duration: const Duration(milliseconds: 1400),
      );
      await Future.delayed(const Duration(milliseconds: 900));
      if (!mounted) return;
      ChatDetailPage.push(context, avatarUrl: DemoAvatars.aanya);
    }
  }

  Future<void> _onRefresh() async {
    final bloc = context.read<HomeBloc>();
    final s = bloc.state;
    // The refresh handler stamps the new state with this id; waiting for it
    // specifically (rather than any HomeLoaded) means an interleaved swipe/undo
    // can't complete the spinner early.
    final expectedId = s is HomeLoaded ? s.refreshId + 1 : 0;
    bloc.add(const RefreshUsers());
    await bloc.stream.firstWhere((st) =>
        (st is HomeLoaded && st.refreshId == expectedId) || st is HomeError);
  }

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      bottom: false,
      child: Column(
        children: [
          HomeTopBar(onBell: _openNotifications),
          Expanded(
            child: BlocBuilder<HomeBloc, HomeState>(
              builder: (context, state) {
                return switch (state) {
                  HomeInitial() ||
                  HomeLoading() =>
                    const ShimmerHomeSkeleton(),
                  HomeError(:final message) => ErrorView(
                      message: message,
                      onRetry: () =>
                          context.read<HomeBloc>().add(const FetchUsers()),
                    ),
                  HomeLoaded() => _buildLoaded(context, state),
                };
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildLoaded(BuildContext context, HomeLoaded state) {
    if (state.isDeckEmpty) {
      return EmptyState(
        emoji: '✨',
        title: "You're all caught up ✨",
        subtitle: 'You have seen everyone for now. Refresh to discover more.',
        action: PillButton(
          label: 'Refresh',
          expand: false,
          onTap: () => context.read<HomeBloc>().add(const RefreshUsers()),
        ),
      );
    }

    final current = state.currentUser!;
    return RefreshIndicator(
      color: AppColors.primary,
      onRefresh: _onRefresh,
      child: LayoutBuilder(
        builder: (context, constraints) {
          return CustomScrollView(
            physics: const AlwaysScrollableScrollPhysics(),
            slivers: [
              SliverToBoxAdapter(
                child: SizedBox(
                  height: constraints.maxHeight,
                  child: Padding(
                    padding: const EdgeInsets.fromLTRB(8, 2, 8, 8),
                    child: RepaintBoundary(
                      child: SwipeCardStack(
                        current: current,
                        next: state.nextUser,
                        deckIndex: state.deckIndex,
                        deckVersion: state.refreshId,
                        canUndo: state.canUndo,
                        onSwipeLeft: () =>
                            context.read<HomeBloc>().add(const SwipeLeft()),
                        onSwipeRight: () =>
                            context.read<HomeBloc>().add(const SwipeRight()),
                        onUndo: () =>
                            context.read<HomeBloc>().add(const UndoSwipe()),
                        onMore: () {},
                        onRose: _openComplimentSheet,
                      ),
                    ),
                  ),
                ),
              ),
              SliverToBoxAdapter(
                child: ProfileDetailSections(user: current),
              ),
            ],
          );
        },
      ),
    );
  }
}
