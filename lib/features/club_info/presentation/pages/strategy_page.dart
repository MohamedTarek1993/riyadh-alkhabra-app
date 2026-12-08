import 'package:flutter/material.dart';

import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/page_hero_banner.dart';
import '../../../../core/widgets/section_intro.dart';
import '../../../club_info/presentation/widgets/club_identity_card.dart';

class StrategyPage extends StatelessWidget {
  const StrategyPage({super.key});

  static Future<void> open(BuildContext context) {
    return Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => const StrategyPage()));
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.clubStrategy)),
      body: ListView(
        children: [
          PageHeroBanner(
            imageUrl: ApiEndpoints.sportsHeroImageUrl,
            badge: l10n.clubStrategy,
            title: l10n.strategyTitle,
            subtitle: l10n.strategySubtitle,
          ),
          SizedBox(height: AppSpacing.lg),
          Padding(
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: AppSpacing.md,
            ),
            child: Column(
              children: [
                ClubIdentityCard(
                  icon: Icons.visibility_outlined,
                  title: l10n.ourVision,
                  body: l10n.strategyVisionBody,
                ),
                SizedBox(height: AppSpacing.sm),
                ClubIdentityCard(
                  icon: Icons.flag_outlined,
                  title: l10n.ourMission,
                  body: l10n.strategyMissionBody,
                ),
              ],
            ),
          ),
          SizedBox(height: AppSpacing.xl),
          SectionIntro(
            badge: l10n.pillarsBadge,
            title: l10n.pillarsTitle,
            subtitle: l10n.pillarsSubtitle,
          ),
          SizedBox(height: AppSpacing.md),
          Padding(
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: AppSpacing.md,
            ),
            child: Column(
              children: [
                for (final (IconData, String, String) pillar in [
                  (
                    Icons.emoji_events_outlined,
                    l10n.pillarExcellenceTitle,
                    l10n.pillarExcellenceBody,
                  ),
                  (
                    Icons.school_outlined,
                    l10n.pillarTalentTitle,
                    l10n.pillarTalentBody,
                  ),
                  (
                    Icons.handshake_outlined,
                    l10n.pillarSustainabilityTitle,
                    l10n.pillarSustainabilityBody,
                  ),
                  (
                    Icons.volunteer_activism_outlined,
                    l10n.pillarCommunityTitle,
                    l10n.pillarCommunityBody,
                  ),
                ]) ...[
                  ClubIdentityCard(
                    icon: pillar.$1,
                    title: pillar.$2,
                    body: pillar.$3,
                  ),
                  SizedBox(height: AppSpacing.sm),
                ],
              ],
            ),
          ),
          SizedBox(height: AppSpacing.xl),
          SectionIntro(
            badge: l10n.goalsBadge,
            title: l10n.goalsTitle,
            subtitle: l10n.goalsSubtitle,
          ),
          SizedBox(height: AppSpacing.md),
          Padding(
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: AppSpacing.md,
            ),
            child: Column(
              children: [
                for (final String goal in [
                  l10n.goalPractice,
                  l10n.goalAcademy,
                  l10n.goalFinance,
                  l10n.goalTitles,
                  l10n.goalDigital,
                ]) ...[
                  _GoalTile(text: goal),
                  SizedBox(height: AppSpacing.xs),
                ],
              ],
            ),
          ),
          SizedBox(height: AppSpacing.xxl),
        ],
      ),
    );
  }
}

class _GoalTile extends StatelessWidget {
  const _GoalTile({required this.text});

  final String text;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(color: AppColors.divider),
      ),
      child: Row(
        children: [
          const Icon(Icons.check_circle_outline, color: AppColors.primary),
          SizedBox(width: AppSpacing.sm),
          Expanded(child: Text(text)),
        ],
      ),
    );
  }
}
