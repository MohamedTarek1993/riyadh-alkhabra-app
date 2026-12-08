import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/brand_cta.dart';
import '../../../../core/widgets/page_hero_banner.dart';
import '../../../../core/widgets/section_intro.dart';
import '../cubit/club_info_cubit.dart';
import '../widgets/club_contact_grid.dart';
import '../widgets/club_identity_card.dart';
import 'contact_page.dart';
import 'strategy_page.dart';

class ClubInfoPage extends StatelessWidget {
  const ClubInfoPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ClubInfoCubit(sl())..load(),
      child: const _ClubInfoView(),
    );
  }
}

class _ClubInfoView extends StatelessWidget {
  const _ClubInfoView();

  Future<void> _open(String url) {
    return launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    return Scaffold(
      body: BlocBuilder<ClubInfoCubit, ClubInfoState>(
        builder: (context, state) {
          return switch (state) {
            ClubInfoInitial() || ClubInfoLoading() => const _ClubInfoLoading(),
            ClubInfoSuccess(:final profile) => RefreshIndicator(
              color: AppColors.primary,
              onRefresh: () => context.read<ClubInfoCubit>().refresh(),
              child: ListView(
                physics: const AlwaysScrollableScrollPhysics(),
                children: [
                  PageHeroBanner(
                    imageUrl: profile.heroImageUrl,
                    badge: l10n.whoWeAre,
                    title: l10n.aboutClubTitle,
                    subtitle: l10n.aboutClubSubtitle,
                  ),
                  SectionIntro(
                    badge: l10n.ourStoryBadge,
                    title: l10n.ourStoryTitle,
                    subtitle: l10n.ourStorySubtitle,
                  ),
                  SizedBox(height: AppSpacing.md),
                  Padding(
                    padding: EdgeInsetsDirectional.symmetric(
                      horizontal: AppSpacing.md,
                    ),
                    child: Column(
                      children: [
                        Text(
                          l10n.ourStoryBodyOne,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyLarge,
                        ),
                        SizedBox(height: AppSpacing.sm),
                        Text(
                          l10n.ourStoryBodyTwo,
                          textAlign: TextAlign.center,
                          style: Theme.of(context).textTheme.bodyMedium,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: AppSpacing.xl),
                  Padding(
                    padding: EdgeInsetsDirectional.symmetric(
                      horizontal: AppSpacing.md,
                    ),
                    child: Column(
                      children: [
                        ClubIdentityCard(
                          icon: Icons.visibility_outlined,
                          title: l10n.ourVision,
                          body: l10n.ourVisionBody,
                        ),
                        SizedBox(height: AppSpacing.sm),
                        ClubIdentityCard(
                          icon: Icons.flag_outlined,
                          title: l10n.ourMission,
                          body: l10n.ourMissionBody,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: AppSpacing.xl),
                  SectionIntro(
                    badge: l10n.ourValuesBadge,
                    title: l10n.ourValuesTitle,
                    subtitle: l10n.ourValuesSubtitle,
                  ),
                  SizedBox(height: AppSpacing.md),
                  Padding(
                    padding: EdgeInsetsDirectional.symmetric(
                      horizontal: AppSpacing.md,
                    ),
                    child: Column(
                      children: [
                        ClubIdentityCard(
                          icon: Icons.groups_outlined,
                          title: l10n.valueBelongingTitle,
                          body: l10n.valueBelongingBody,
                        ),
                        SizedBox(height: AppSpacing.sm),
                        ClubIdentityCard(
                          icon: Icons.emoji_events_outlined,
                          title: l10n.valueExcellenceTitle,
                          body: l10n.valueExcellenceBody,
                        ),
                        SizedBox(height: AppSpacing.sm),
                        ClubIdentityCard(
                          icon: Icons.favorite_outline,
                          title: l10n.valueHealthTitle,
                          body: l10n.valueHealthBody,
                        ),
                        SizedBox(height: AppSpacing.sm),
                        ClubIdentityCard(
                          icon: Icons.public_outlined,
                          title: l10n.valueCommunityTitle,
                          body: l10n.valueCommunityBody,
                        ),
                      ],
                    ),
                  ),
                  SizedBox(height: AppSpacing.xl),
                  SectionIntro(
                    badge: l10n.milestonesBadge,
                    title: l10n.milestonesTitle,
                    subtitle: l10n.milestonesSubtitle,
                  ),
                  SizedBox(height: AppSpacing.md),
                  Padding(
                    padding: EdgeInsetsDirectional.symmetric(
                      horizontal: AppSpacing.md,
                    ),
                    child: ClubIdentityCard(
                      icon: Icons.history_edu_outlined,
                      title: l10n.milestoneFoundingTitle,
                      body: l10n.milestoneFoundingBody,
                    ),
                  ),
                  SizedBox(height: AppSpacing.xl),
                  SectionIntro(
                    badge: l10n.facilitiesBadge,
                    title: l10n.facilitiesTitle,
                    subtitle: l10n.facilitiesSubtitle,
                  ),
                  SizedBox(height: AppSpacing.md),
                  Padding(
                    padding: EdgeInsetsDirectional.symmetric(
                      horizontal: AppSpacing.md,
                    ),
                    child: ClubIdentityCard(
                      icon: Icons.stadium_outlined,
                      title: l10n.facilityStadiumTitle,
                      body: l10n.facilityStadiumBody,
                    ),
                  ),
                  SizedBox(height: AppSpacing.xl),
                  SectionIntro(
                    badge: l10n.hereToHelp,
                    title: l10n.contactUs,
                    subtitle: l10n.contactUsSubtitle,
                  ),
                  SizedBox(height: AppSpacing.md),
                  ClubContactGrid(
                    contact: profile.contact,
                    addressLabel: l10n.address,
                    phoneLabel: l10n.phone,
                    emailLabel: l10n.email,
                    hoursLabel: l10n.workingHours,
                  ),
                  SizedBox(height: AppSpacing.xl),
                  BrandCta(
                    title: l10n.joinTheJourneyTitle,
                    subtitle: l10n.joinTheJourneySubtitle,
                    actionLabel: l10n.sendMessage,
                    onAction: () => ContactPage.open(context),
                  ),
                  TextButton(
                    onPressed: () => StrategyPage.open(context),
                    child: Text(l10n.viewStrategy),
                  ),
                  TextButton(
                    onPressed: () => _open(ApiEndpoints.privacyPageUrl),
                    child: Text(l10n.privacyPolicy),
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

class _ClubInfoLoading extends StatelessWidget {
  const _ClubInfoLoading();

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
          SizedBox(height: AppSpacing.lg),
          Container(
            height: 120.h,
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            ),
          ),
          SizedBox(height: AppSpacing.md),
          Container(
            height: 160.h,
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
