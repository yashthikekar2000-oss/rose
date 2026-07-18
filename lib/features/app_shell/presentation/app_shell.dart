import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../core/di/injector.dart';
import '../../../core/theme/app_colors.dart';
import '../../../shared/widgets/app_bottom_nav.dart';
import '../../admirers/presentation/admirers_page.dart';
import '../../chat/presentation/messages_page.dart';
import '../../date_now/presentation/date_now_page.dart';
import '../../events/presentation/events_page.dart';
import '../../home/presentation/bloc/home_bloc.dart';
import '../../home/presentation/pages/home_page.dart';

/// Root scaffold — IndexedStack keeps each tab's state; custom bottom nav.
class AppShell extends StatefulWidget {
  const AppShell({super.key});

  @override
  State<AppShell> createState() => _AppShellState();
}

class _AppShellState extends State<AppShell> {
  int _index = 0;

  late final List<Widget> _pages = [
    BlocProvider<HomeBloc>(
      create: (_) => sl<HomeBloc>(),
      child: const HomePage(),
    ),
    const DateNowPage(),
    const AdmirersPage(),
    const MessagesPage(),
    const EventsPage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.bg,
      body: IndexedStack(index: _index, children: _pages),
      bottomNavigationBar: AppBottomNav(
        currentIndex: _index,
        onTap: (i) => setState(() => _index = i),
      ),
    );
  }
}
