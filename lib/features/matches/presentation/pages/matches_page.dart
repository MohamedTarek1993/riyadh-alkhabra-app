import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../cubit/matches_cubit.dart';
import '../widgets/attendance_tips_grid.dart';
import '../widgets/event_card.dart';
import '../widgets/events_alerts_cta.dart';
import '../widgets/events_hero_banner.dart';
import '../widgets/events_section_intro.dart';
import 'event_detail_page.dart';

class MatchesPage extends StatelessWidget {
  const MatchesPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => MatchesCubit(sl())..load(),
      child: const _MatchesView(),
    );
  }
}

class _MatchesView extends StatelessWidget {
  const _MatchesView();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    return Scaffold(
      body: BlocBuilder<MatchesCubit, MatchesState>(
        builder: (context, state) {
          return switch (state) {
            MatchesInitial() || MatchesLoading() => const _EventsLoading(),
            MatchesError(:final message) => Center(
              child: Padding(
                padding: EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(message, textAlign: TextAlign.center),
                    SizedBox(height: AppSpacing.md),
                    FilledButton(
                      onPressed: () => context.read<MatchesCubit>().load(),
                      child: Text(l10n.retry),
                    ),
                  ],
                ),
              ),
            ),
            MatchesSuccess(:final upcoming, :final past) => RefreshIndicator(
              color: AppColors.primary,
              onRefresh: () => context.read<MatchesCubit>().refresh(),
              child: CustomScrollView(
                physics: const AlwaysScrollableScrollPhysics(),
                slivers: [
                  SliverToBoxAdapter(
                    child: EventsHeroBanner(
                      badge: l10n.eventsAgenda,
                      title: l10n.upcomingEvents,
                      subtitle: l10n.upcomingEventsSubtitle,
                    ),
                  ),
                  SliverToBoxAdapter(
                    child: EventsSectionIntro(
                      badge: l10n.eventsAgenda,
                      title: l10n.upcomingEvents,
                      subtitle: l10n.upcomingEventsSubtitle,
                    ),
                  ),
                  SliverToBoxAdapter(child: SizedBox(height: AppSpacing.md)),
                  if (upcoming.isEmpty)
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: AppSpacing.lg),
                        child: Center(child: Text(l10n.emptyEvents)),
                      ),
                    )
                  else
                    SliverPadding(
                      padding: EdgeInsetsDirectional.symmetric(
                        horizontal: AppSpacing.md,
                      ),
                      sliver: SliverList.separated(
                        itemCount: upcoming.length,
                        separatorBuilder: (context, index) =>
                            SizedBox(height: AppSpacing.md),
                        itemBuilder: (context, index) {
                          final event = upcoming[index];
                          return EventCard(
                            event: event,
                            onTap: () =>
                                EventDetailPage.open(context, event.id),
                          );
                        },
                      ),
                    ),
                  SliverToBoxAdapter(child: SizedBox(height: AppSpacing.xl)),
                  SliverToBoxAdapter(
                    child: EventsSectionIntro(
                      badge: l10n.pastEventsBadge,
                      title: l10n.pastEvents,
                      subtitle: l10n.pastEventsSubtitle,
                    ),
                  ),
                  SliverToBoxAdapter(child: SizedBox(height: AppSpacing.md)),
                  if (past.isEmpty)
                    SliverToBoxAdapter(
                      child: Padding(
                        padding: EdgeInsets.symmetric(vertical: AppSpacing.md),
                        child: Center(child: Text(l10n.emptyPastEvents)),
                      ),
                    )
                  else
                    SliverPadding(
                      padding: EdgeInsetsDirectional.symmetric(
                        horizontal: AppSpacing.md,
                      ),
                      sliver: SliverList.separated(
                        itemCount: past.length,
                        separatorBuilder: (context, index) =>
                            SizedBox(height: AppSpacing.md),
                        itemBuilder: (context, index) {
                          final event = past[index];
                          return EventCard(
                            event: event,
                            showEndedBadge: true,
                            onTap: () =>
                                EventDetailPage.open(context, event.id),
                          );
                        },
                      ),
                    ),
                  SliverToBoxAdapter(child: SizedBox(height: AppSpacing.xl)),
                  SliverToBoxAdapter(
                    child: EventsSectionIntro(
                      badge: l10n.attendanceGuide,
                      title: l10n.attendanceTipsTitle,
                      subtitle: l10n.attendanceTipsSubtitle,
                    ),
                  ),
                  SliverToBoxAdapter(child: SizedBox(height: AppSpacing.md)),
                  SliverToBoxAdapter(
                    child: AttendanceTipsGrid(
                      tips: [
                        AttendanceTip(
                          icon: Icons.confirmation_number_outlined,
                          title: l10n.tipBookTitle,
                          body: l10n.tipBookBody,
                        ),
                        AttendanceTip(
                          icon: Icons.schedule,
                          title: l10n.tipArriveTitle,
                          body: l10n.tipArriveBody,
                        ),
                        AttendanceTip(
                          icon: Icons.local_parking_outlined,
                          title: l10n.tipParkingTitle,
                          body: l10n.tipParkingBody,
                        ),
                        AttendanceTip(
                          icon: Icons.health_and_safety_outlined,
                          title: l10n.tipSafetyTitle,
                          body: l10n.tipSafetyBody,
                        ),
                      ],
                    ),
                  ),
                  SliverToBoxAdapter(child: SizedBox(height: AppSpacing.xl)),
                  SliverToBoxAdapter(
                    child: EventsAlertsCta(
                      title: l10n.eventsAlertsTitle,
                      subtitle: l10n.eventsAlertsSubtitle,
                    ),
                  ),
                  SliverToBoxAdapter(child: SizedBox(height: AppSpacing.xxl)),
                ],
              ),
            ),
          };
        },
      ),
    );
  }
}

class _EventsLoading extends StatelessWidget {
  const _EventsLoading();

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.divider,
      highlightColor: AppColors.surface,
      child: ListView(
        padding: EdgeInsets.all(AppSpacing.md),
        children: [
          Container(
            height: 210.h,
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
            ),
          ),
          SizedBox(height: AppSpacing.md),
          Container(height: 24.h, color: AppColors.surface),
          SizedBox(height: AppSpacing.md),
          Container(
            height: 220.h,
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            ),
          ),
          SizedBox(height: AppSpacing.md),
          Container(
            height: 220.h,
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            ),
          ),
        ],
      ),
    );
  }
}
