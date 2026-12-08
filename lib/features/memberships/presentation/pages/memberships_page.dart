import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/brand_cta.dart';
import '../../../../core/widgets/page_hero_banner.dart';
import '../../../../core/widgets/section_intro.dart';
import '../../../squad/presentation/pages/member_detail_page.dart';
import '../../data/memberships_catalog.dart';
import '../cubit/memberships_cubit.dart';
import '../widgets/membership_benefits_grid.dart';
import '../widgets/membership_comparison_table.dart';
import '../widgets/membership_faq_list.dart';
import '../widgets/membership_members_slider.dart';
import '../widgets/membership_plan_card.dart';
import '../../../forms/presentation/widgets/club_request_forms.dart';
import '../../../forms/presentation/widgets/form_options_host.dart';
import '../../../matches/presentation/widgets/events_alerts_cta.dart';

class MembershipsPage extends StatelessWidget {
  const MembershipsPage({super.key});

  static Future<void> open(BuildContext context) {
    return Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => const MembershipsPage()));
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => MembershipsCubit(sl(), sl())..load(),
      child: const FormOptionsHost(child: _MembershipsView()),
    );
  }
}

class _MembershipsView extends StatefulWidget {
  const _MembershipsView();

  @override
  State<_MembershipsView> createState() => _MembershipsViewState();
}

class _MembershipsViewState extends State<_MembershipsView> {
  final GlobalKey _formKey = GlobalKey();

  void _scrollToForm() {
    final BuildContext? target = _formKey.currentContext;
    if (target == null) {
      return;
    }
    Scrollable.ensureVisible(
      target,
      duration: const Duration(milliseconds: 450),
      curve: Curves.easeOutCubic,
    );
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final List<MembershipPackage> packages = _packagesOf(
      context.watch<MembershipsCubit>().state,
    );

    return Scaffold(
      appBar: AppBar(title: Text(l10n.memberships)),
      body: RefreshIndicator(
        color: AppColors.primary,
        onRefresh: () => context.read<MembershipsCubit>().load(),
        child: ListView(
          physics: const AlwaysScrollableScrollPhysics(),
          children: [
            PageHeroBanner(
              imageUrl: ApiEndpoints.membershipsHeroImageUrl,
              badge: l10n.joinUs,
              title: l10n.membershipPackages,
              subtitle: l10n.membershipPackagesSubtitle,
            ),
            SectionIntro(
              badge: l10n.joinUs,
              title: l10n.membershipPackages,
              subtitle: l10n.membershipPackagesSubtitle,
            ),
            SizedBox(height: AppSpacing.md),
            Padding(
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: AppSpacing.md,
              ),
              child: Column(
                children: [
                  for (int i = 0; i < packages.length; i++) ...[
                    MembershipPlanCard(
                      package: packages[i],
                      subscribeLabel: l10n.subscribeNow,
                      onSubscribe: _scrollToForm,
                    ),
                    if (i != packages.length - 1) SizedBox(height: AppSpacing.md),
                  ],
                ],
              ),
            ),
            SizedBox(height: AppSpacing.xl),
            SectionIntro(badge: l10n.membersBadge, title: l10n.ourMembers),
            SizedBox(height: AppSpacing.md),
            BlocBuilder<MembershipsCubit, MembershipsState>(
              builder: (context, state) {
                return switch (state) {
                  MembershipsInitial() ||
                  MembershipsLoading() => const _MembersShimmer(),
                  MembershipsError(:final message) => Padding(
                    padding: EdgeInsets.all(AppSpacing.md),
                    child: Column(
                      children: [
                        Text(message, textAlign: TextAlign.center),
                        SizedBox(height: AppSpacing.sm),
                        FilledButton(
                          onPressed: () =>
                              context.read<MembershipsCubit>().load(),
                          child: Text(l10n.retry),
                        ),
                      ],
                    ),
                  ),
                  MembershipsSuccess(:final members) =>
                    members.isEmpty
                        ? Padding(
                            padding: EdgeInsets.all(AppSpacing.md),
                            child: Center(child: Text(l10n.emptyMembers)),
                          )
                        : MembershipMembersSlider(
                            members: members,
                            onTap: (id) => MemberDetailPage.open(context, id),
                          ),
                };
              },
            ),
            SizedBox(height: AppSpacing.xl),
            SectionIntro(
              badge: l10n.exclusiveBenefitsBadge,
              title: l10n.exclusiveBenefitsTitle,
              subtitle: l10n.exclusiveBenefitsSubtitle,
            ),
            SizedBox(height: AppSpacing.md),
            const MembershipBenefitsGrid(benefits: MembershipsCatalog.benefits),
            SizedBox(height: AppSpacing.xl),
            SectionIntro(
              badge: l10n.comparePackagesBadge,
              title: l10n.comparePackagesTitle,
              subtitle: l10n.comparePackagesSubtitle,
            ),
            SizedBox(height: AppSpacing.md),
            MembershipComparisonTable(
              packages: packages,
              rows: MembershipsCatalog.comparison,
              featureLabel: l10n.comparisonFeature,
            ),
            SizedBox(height: AppSpacing.xl),
            SectionIntro(
              badge: l10n.membershipFaqBadge,
              title: l10n.membershipFaqTitle,
              subtitle: l10n.membershipFaqSubtitle,
            ),
            SizedBox(height: AppSpacing.md),
            const MembershipFaqList(faqs: MembershipsCatalog.faqs),
            SizedBox(height: AppSpacing.xl),
            SectionIntro(
              badge: l10n.registerNow,
              title: l10n.membershipFormTitle,
              subtitle: l10n.membershipFormSubtitle,
            ),
            SizedBox(height: AppSpacing.md),
            Padding(
              key: _formKey,
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: AppSpacing.md,
              ),
              child: const MembershipForm(),
            ),
            SizedBox(height: AppSpacing.xl),
            BrandCta(
              title: l10n.startJourneyTitle,
              subtitle: l10n.startJourneySubtitle,
              actionLabel: l10n.registerNow,
              onAction: _scrollToForm,
            ),
            SizedBox(height: AppSpacing.xl),
            EventsAlertsCta(
              title: l10n.eventsAlertsTitle,
              subtitle: l10n.eventsAlertsSubtitle,
            ),
            SizedBox(height: AppSpacing.xxl),
          ],
        ),
      ),
    );
  }

  List<MembershipPackage> _packagesOf(MembershipsState state) {
    return switch (state) {
      MembershipsSuccess(:final packages) when packages.isNotEmpty => packages,
      MembershipsError(:final packages) when packages.isNotEmpty => packages,
      _ => MembershipsCatalog.packages,
    };
  }
}

class _MembersShimmer extends StatelessWidget {
  const _MembersShimmer();

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.divider,
      highlightColor: AppColors.surface,
      child: SizedBox(
        height: 210.h,
        child: ListView.separated(
          scrollDirection: Axis.horizontal,
          padding: EdgeInsetsDirectional.symmetric(horizontal: AppSpacing.md),
          itemCount: 3,
          separatorBuilder: (context, index) => SizedBox(width: AppSpacing.sm),
          itemBuilder: (context, index) {
            return Container(
              width: 150.w,
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
              ),
            );
          },
        ),
      ),
    );
  }
}
