import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/app_spacing.dart';
import '../localization/generated/app_localizations.dart';
import '../theme/app_colors.dart';
import '../../features/memberships/presentation/pages/memberships_page.dart';
import '../../features/sports/presentation/pages/sports_page.dart';
import '../../features/careers/presentation/pages/jobs_page.dart';
import '../../features/club_info/presentation/pages/contact_page.dart';
import '../../features/club_info/presentation/pages/strategy_page.dart';
import '../../features/surveys/presentation/pages/surveys_page.dart';
import 'club_logo.dart';

class AppDrawer extends StatelessWidget {
  const AppDrawer({
    super.key,
    required this.selectedIndex,
    required this.onSelect,
  });

  final int selectedIndex;
  final ValueChanged<int> onSelect;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    return Drawer(
      backgroundColor: AppColors.surface,
      child: SafeArea(
        child: Column(
          children: [
            Container(
              width: double.infinity,
              padding: EdgeInsetsDirectional.fromSTEB(
                AppSpacing.lg,
                AppSpacing.lg,
                AppSpacing.lg,
                AppSpacing.md,
              ),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topRight,
                  end: Alignment.bottomLeft,
                  colors: [AppColors.primary, AppColors.primaryDark],
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const ClubLogo(size: 72, onPrimary: true),
                  SizedBox(height: AppSpacing.sm),
                  Text(
                    l10n.appName,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: AppColors.textOnPrimary,
                      fontSize: 22.sp,
                    ),
                  ),
                  Text(
                    l10n.appNameFull,
                    style: Theme.of(context).textTheme.bodySmall?.copyWith(
                      color: AppColors.accentOnDark,
                      fontSize: 12.sp,
                    ),
                  ),
                ],
              ),
            ),
            Expanded(
              child: ListView(
                padding: EdgeInsets.symmetric(vertical: AppSpacing.sm),
                children: [
                  _item(
                    context,
                    index: 0,
                    icon: Icons.home_outlined,
                    selectedIcon: Icons.home,
                    label: l10n.home,
                  ),
                  _item(
                    context,
                    index: 1,
                    icon: Icons.article_outlined,
                    selectedIcon: Icons.article,
                    label: l10n.news,
                  ),
                  _pushItem(
                    context,
                    icon: Icons.sports_soccer_outlined,
                    label: l10n.sportsTeams,
                    page: const SportsPage(),
                  ),
                  _item(
                    context,
                    index: 2,
                    icon: Icons.event_outlined,
                    selectedIcon: Icons.event,
                    label: l10n.matches,
                  ),
                  _item(
                    context,
                    index: 3,
                    icon: Icons.groups_outlined,
                    selectedIcon: Icons.groups,
                    label: l10n.squad,
                  ),
                  _pushItem(
                    context,
                    icon: Icons.card_membership_outlined,
                    label: l10n.memberships,
                    page: const MembershipsPage(),
                  ),
                  _pushItem(
                    context,
                    icon: Icons.work_outline,
                    label: l10n.careers,
                    page: const JobsPage(),
                  ),
                  _pushItem(
                    context,
                    icon: Icons.poll_outlined,
                    label: l10n.surveys,
                    page: const SurveysPage(),
                  ),
                  _pushItem(
                    context,
                    icon: Icons.mail_outline,
                    label: l10n.contactUs,
                    page: const ContactPage(),
                  ),
                  _pushItem(
                    context,
                    icon: Icons.account_tree_outlined,
                    label: l10n.clubStrategy,
                    page: const StrategyPage(),
                  ),
                  _item(
                    context,
                    index: 4,
                    icon: Icons.emoji_events_outlined,
                    selectedIcon: Icons.emoji_events,
                    label: l10n.club,
                  ),
                ],
              ),
            ),
            Padding(
              padding: EdgeInsets.all(AppSpacing.md),
              child: Text(
                l10n.menuCloseHint,
                style: Theme.of(context).textTheme.bodySmall,
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _item(
    BuildContext context, {
    required int index,
    required IconData icon,
    required IconData selectedIcon,
    required String label,
  }) {
    final bool selected = selectedIndex == index;
    return ListTile(
      selected: selected,
      selectedTileColor: AppColors.primary.withValues(alpha: 0.12),
      leading: Icon(
        selected ? selectedIcon : icon,
        color: selected ? AppColors.primary : AppColors.textSecondary,
        size: 22.r,
      ),
      title: Text(
        label,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
          color: selected ? AppColors.primary : AppColors.textPrimary,
          fontWeight: selected ? FontWeight.w800 : FontWeight.w600,
        ),
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      ),
      onTap: () {
        Navigator.of(context).pop();
        onSelect(index);
      },
    );
  }

  Widget _pushItem(
    BuildContext context, {
    required IconData icon,
    required String label,
    required Widget page,
  }) {
    return ListTile(
      leading: Icon(icon, color: AppColors.textSecondary, size: 22.r),
      title: Text(
        label,
        style: Theme.of(context).textTheme.titleMedium?.copyWith(
          color: AppColors.textPrimary,
          fontWeight: FontWeight.w600,
        ),
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      ),
      onTap: () {
        final NavigatorState navigator = Navigator.of(context);
        navigator.pop();
        navigator.push(MaterialPageRoute<void>(builder: (_) => page));
      },
    );
  }
}
