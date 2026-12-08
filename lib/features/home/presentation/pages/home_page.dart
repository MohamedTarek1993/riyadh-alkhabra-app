import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/routing/main_shell_cubit.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/section_header.dart';
import '../../../club_info/presentation/pages/contact_page.dart';
import '../../../matches/presentation/widgets/events_alerts_cta.dart';
import '../../../memberships/presentation/pages/memberships_page.dart';
import '../../../sports/presentation/pages/sports_page.dart';
import '../cubit/home_cubit.dart';
import '../widgets/home_contact_section.dart';
import '../widgets/home_events_section.dart';
import '../widgets/home_hero_section.dart';
import '../widgets/home_memberships_section.dart';
import '../widgets/home_news_slider.dart';
import '../widgets/home_products_section.dart';
import '../widgets/home_teams_section.dart';

class HomePage extends StatelessWidget {
  const HomePage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => HomeCubit(sl())..load(),
      child: const _HomeView(),
    );
  }
}

class _HomeView extends StatelessWidget {
  const _HomeView();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    return Scaffold(
      body: BlocBuilder<HomeCubit, HomeState>(
        builder: (context, state) {
          return switch (state) {
            HomeInitial() || HomeLoading() => const _HomeLoading(),
            HomeError(:final message) => _HomeErrorView(
              message: message,
              onRetry: () => context.read<HomeCubit>().load(),
            ),
            HomeSuccess(:final feed) => RefreshIndicator(
              color: AppColors.primary,
              onRefresh: () => context.read<HomeCubit>().load(),
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  HomeHeroSection(
                    yearsLabel: feed.statsYears,
                    clientsLabel: feed.statsClients,
                    primaryActionLabel: l10n.joinTheFamily,
                    secondaryActionLabel: l10n.learnAboutUs,
                    onPrimaryAction: () => MembershipsPage.open(context),
                    onSecondaryAction: () =>
                        context.read<MainShellCubit>().selectTab(4),
                    slides: [
                      HomeHeroSlide(
                        imageUrl: ApiEndpoints.homeHeroImageUrl,
                        badge: feed.heroBadge,
                        title: feed.heroTitle,
                        body: feed.heroBody,
                      ),
                      HomeHeroSlide(
                        imageUrl: ApiEndpoints.membershipsHeroImageUrl,
                        badge: l10n.joinUs,
                        title: l10n.clubLegacyTitle,
                        body: l10n.clubLegacyBody,
                      ),
                      HomeHeroSlide(
                        imageUrl: ApiEndpoints.sportsHeroImageUrl,
                        badge: l10n.ourSports,
                        title: l10n.sportsTeams,
                        body: l10n.sportsTeamsSubtitle,
                      ),
                      HomeHeroSlide(
                        imageUrl: ApiEndpoints.eventsHeroImageUrl,
                        badge: l10n.eventsAgenda,
                        title: l10n.upcomingEvents,
                        body: l10n.upcomingEventsSubtitle,
                      ),
                    ],
                  ),
                  SectionHeader(title: l10n.clubNews),
                  SizedBox(height: AppSpacing.sm),
                  if (feed.news.isEmpty)
                    _EmptyHint(text: l10n.emptyNews)
                  else
                    HomeNewsSlider(posts: feed.news),
                  SizedBox(height: AppSpacing.lg),
                  SectionHeader(
                    title: feed.sportsTitle,
                    actionLabel: l10n.seeAll,
                    onAction: () => SportsPage.open(context),
                  ),
                  SizedBox(height: AppSpacing.sm),
                  HomeTeamsSection(
                    teams: feed.teams,
                    subtitle: feed.sportsBody,
                    onTap: () => SportsPage.open(context),
                  ),
                  SizedBox(height: AppSpacing.lg),
                  SectionHeader(title: l10n.upcomingEvents),
                  SizedBox(height: AppSpacing.sm),
                  if (feed.events.isEmpty)
                    _EmptyHint(text: l10n.emptyEvents)
                  else
                    HomeEventsSection(events: feed.events),
                  SizedBox(height: AppSpacing.lg),
                  SectionHeader(
                    title: l10n.memberships,
                    actionLabel: l10n.seeAll,
                    onAction: () => MembershipsPage.open(context),
                  ),
                  SizedBox(height: AppSpacing.sm),
                  HomeMembershipsSection(
                    plans: feed.memberships,
                    onTap: () => MembershipsPage.open(context),
                  ),
                  SizedBox(height: AppSpacing.lg),
                  SectionHeader(title: l10n.clubProducts),
                  SizedBox(height: AppSpacing.sm),
                  if (feed.products.isEmpty)
                    _EmptyHint(text: l10n.emptyProducts)
                  else
                    HomeProductsSection(products: feed.products),
                  SizedBox(height: AppSpacing.lg),
                  SectionHeader(title: feed.contactTitle),
                  SizedBox(height: AppSpacing.sm),
                  HomeContactSection(
                    contact: feed.contact,
                    onMessage: () => ContactPage.open(context),
                  ),
                  SizedBox(height: AppSpacing.lg),
                  EventsAlertsCta(
                    title: l10n.newsletterTitle,
                    subtitle: l10n.newsletterSubtitle,
                  ),
                  SizedBox(height: AppSpacing.xxl),
                ],
              ),
            ),
          };
        },
      ),
    );
  }
}

class _HomeLoading extends StatelessWidget {
  const _HomeLoading();

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.divider,
      highlightColor: AppColors.surface,
      child: ListView(
        padding: EdgeInsets.all(AppSpacing.md),
        children: [
          Container(height: 320.h, color: AppColors.surface),
          SizedBox(height: AppSpacing.md),
          Container(height: 24.h, width: 140.w, color: AppColors.surface),
          SizedBox(height: AppSpacing.sm),
          Container(
            height: 200.h,
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            ),
          ),
          SizedBox(height: AppSpacing.md),
          Container(height: 24.h, width: 160.w, color: AppColors.surface),
          SizedBox(height: AppSpacing.sm),
          Row(
            children: [
              Expanded(
                child: Container(height: 110.h, color: AppColors.surface),
              ),
              SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Container(height: 110.h, color: AppColors.surface),
              ),
            ],
          ),
        ],
      ),
    );
  }
}

class _HomeErrorView extends StatelessWidget {
  const _HomeErrorView({required this.message, required this.onRetry});

  final String message;
  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    return Center(
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.lg),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Icon(Icons.wifi_off_rounded, size: 48.r, color: AppColors.primary),
            SizedBox(height: AppSpacing.md),
            Text(
              message,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyLarge,
            ),
            SizedBox(height: AppSpacing.md),
            FilledButton(onPressed: onRetry, child: Text(l10n.retry)),
          ],
        ),
      ),
    );
  }
}

class _EmptyHint extends StatelessWidget {
  const _EmptyHint({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.symmetric(horizontal: AppSpacing.md),
      child: Text(text, style: Theme.of(context).textTheme.bodyMedium),
    );
  }
}
