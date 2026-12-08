import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../localization/generated/app_localizations.dart';
import '../theme/app_colors.dart';
import '../widgets/app_drawer.dart';
import '../widgets/club_logo.dart';
import '../../features/club_info/presentation/pages/club_info_page.dart';
import '../../features/home/presentation/pages/home_page.dart';
import '../../features/matches/presentation/pages/matches_page.dart';
import '../../features/news/presentation/pages/news_page.dart';
import '../../features/squad/presentation/pages/squad_page.dart';
import 'main_shell_cubit.dart';

class MainShell extends StatelessWidget {
  const MainShell({super.key});

  static const List<Widget> _pages = [
    HomePage(),
    NewsPage(),
    MatchesPage(),
    SquadPage(),
    ClubInfoPage(),
  ];

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    return BlocProvider(
      create: (_) => MainShellCubit(),
      child: BlocBuilder<MainShellCubit, int>(
        builder: (context, index) {
          return Scaffold(
            appBar: AppBar(
              backgroundColor: AppColors.primary,
              foregroundColor: AppColors.textOnPrimary,
              centerTitle: true,
              toolbarHeight: 64.h,
              titleSpacing: 8.w,
              title: ClubLogo(
                size: 42,
                showTitle: true,
                title: l10n.appName,
                onPrimary: true,
                titleFontSize: 17,
              ),
              iconTheme: IconThemeData(
                color: AppColors.textOnPrimary,
                size: 24.r,
              ),
            ),
            drawer: AppDrawer(
              selectedIndex: index,
              onSelect: context.read<MainShellCubit>().selectTab,
            ),
            body: _TabTransition(
              index: index,
              child: IndexedStack(index: index, children: _pages),
            ),
            bottomNavigationBar: NavigationBar(
              selectedIndex: index,
              onDestinationSelected: context.read<MainShellCubit>().selectTab,
              destinations: [
                NavigationDestination(
                  icon: const Icon(Icons.home_outlined),
                  selectedIcon: const Icon(Icons.home),
                  label: l10n.home,
                ),
                NavigationDestination(
                  icon: const Icon(Icons.article_outlined),
                  selectedIcon: const Icon(Icons.article),
                  label: l10n.news,
                ),
                NavigationDestination(
                  icon: const Icon(Icons.event_outlined),
                  selectedIcon: const Icon(Icons.event),
                  label: l10n.matches,
                ),
                NavigationDestination(
                  icon: const Icon(Icons.groups_outlined),
                  selectedIcon: const Icon(Icons.groups),
                  label: l10n.squad,
                ),
                NavigationDestination(
                  icon: const Icon(Icons.emoji_events_outlined),
                  selectedIcon: const Icon(Icons.emoji_events),
                  label: l10n.club,
                ),
              ],
            ),
          );
        },
      ),
    );
  }
}

class _TabTransition extends StatefulWidget {
  const _TabTransition({required this.index, required this.child});

  final int index;
  final Widget child;

  @override
  State<_TabTransition> createState() => _TabTransitionState();
}

class _TabTransitionState extends State<_TabTransition>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 320),
      value: 1,
    );
  }

  @override
  void didUpdateWidget(covariant _TabTransition oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.index != widget.index) {
      _controller.forward(from: 0);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return AnimatedBuilder(
      animation: _controller,
      builder: (context, child) {
        final double t = Curves.easeOutCubic.transform(_controller.value);
        return Opacity(
          opacity: 0.4 + (0.6 * t),
          child: Transform.translate(
            offset: Offset(0, (1 - t) * 14),
            child: child,
          ),
        );
      },
      child: widget.child,
    );
  }
}
