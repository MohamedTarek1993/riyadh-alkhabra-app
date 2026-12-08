import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../../../core/widgets/brand_cta.dart';
import '../../../../core/widgets/page_hero_banner.dart';
import '../../../../core/widgets/section_intro.dart';
import '../../data/sports_catalog.dart';
import '../widgets/sport_detail_card.dart';
import '../widgets/sport_grid_card.dart';
import '../widgets/training_schedule_list.dart';
import '../../../club_info/presentation/pages/contact_page.dart';

class SportsPage extends StatefulWidget {
  const SportsPage({super.key});

  static Future<void> open(BuildContext context) {
    return Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => const SportsPage()));
  }

  @override
  State<SportsPage> createState() => _SportsPageState();
}

class _SportsPageState extends State<SportsPage> {
  String _selectedId = SportsCatalog.sports.first.id;

  ClubSport get _selected => SportsCatalog.sports.firstWhere(
    (sport) => sport.id == _selectedId,
    orElse: () => SportsCatalog.sports.first,
  );

  void _openRegister() {
    ContactPage.open(context);
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.sportsTeams)),
      body: ListView(
        children: [
          PageHeroBanner(
            imageUrl: ApiEndpoints.sportsHeroImageUrl,
            badge: l10n.ourSports,
            title: l10n.sportsTeams,
            subtitle: l10n.sportsPageSubtitle,
          ),
          SectionIntro(
            badge: l10n.ourSports,
            title: l10n.sportsTeams,
            subtitle: l10n.sportsPageSubtitle,
          ),
          SizedBox(height: AppSpacing.md),
          Padding(
            padding: EdgeInsetsDirectional.symmetric(horizontal: AppSpacing.md),
            child: GridView.builder(
              shrinkWrap: true,
              physics: const NeverScrollableScrollPhysics(),
              itemCount: SportsCatalog.sports.length,
              gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
                crossAxisCount: 2,
                mainAxisSpacing: AppSpacing.sm,
                crossAxisSpacing: AppSpacing.sm,
                childAspectRatio: 1.15,
              ),
              itemBuilder: (context, index) {
                final ClubSport sport = SportsCatalog.sports[index];
                return SportGridCard(
                  sport: sport,
                  selected: sport.id == _selectedId,
                  onTap: () => setState(() => _selectedId = sport.id),
                );
              },
            ),
          ),
          SizedBox(height: AppSpacing.xl),
          SectionIntro(
            badge: l10n.teamDetailsBadge,
            title: l10n.exploreSportsTitle,
            subtitle: l10n.exploreSportsSubtitle,
          ),
          SizedBox(height: AppSpacing.md),
          SizedBox(
            height: 42.h,
            child: ListView.separated(
              scrollDirection: Axis.horizontal,
              padding: EdgeInsetsDirectional.symmetric(
                horizontal: AppSpacing.md,
              ),
              itemCount: SportsCatalog.sports.length,
              separatorBuilder: (context, index) =>
                  SizedBox(width: AppSpacing.xs),
              itemBuilder: (context, index) {
                final ClubSport sport = SportsCatalog.sports[index];
                final bool selected = sport.id == _selectedId;
                return ChoiceChip(
                  label: Text(sport.title),
                  selected: selected,
                  onSelected: (_) => setState(() => _selectedId = sport.id),
                  selectedColor: AppColors.primary,
                  backgroundColor: AppColors.surface,
                  labelStyle: AppTextStyles.ibmPlex(
                    color: selected
                        ? AppColors.textOnPrimary
                        : AppColors.textPrimary,
                    fontWeight: FontWeight.w600,
                    fontSize: 12,
                  ),
                  side: BorderSide(
                    color: selected ? AppColors.primary : AppColors.divider,
                  ),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
                  ),
                  showCheckmark: false,
                );
              },
            ),
          ),
          SizedBox(height: AppSpacing.md),
          Padding(
            padding: EdgeInsetsDirectional.symmetric(horizontal: AppSpacing.md),
            child: SportDetailCard(
              sport: _selected,
              teamsLabel: l10n.sportTeamsCount,
              playersLabel: l10n.sportPlayersCount,
              coachesLabel: l10n.sportCoachesCount,
              achievementsTitle: l10n.topAchievements,
            ),
          ),
          SizedBox(height: AppSpacing.xl),
          SectionIntro(
            badge: l10n.trainingProgramBadge,
            title: l10n.weeklyTrainingTitle,
            subtitle: l10n.weeklyTrainingSubtitle,
          ),
          SizedBox(height: AppSpacing.md),
          const TrainingScheduleList(days: SportsCatalog.schedule),
          SizedBox(height: AppSpacing.xl),
          BrandCta(
            title: l10n.joinATeamTitle,
            subtitle: l10n.joinATeamSubtitle,
            actionLabel: l10n.registerInterest,
            onAction: _openRegister,
          ),
          SizedBox(height: AppSpacing.xxl),
        ],
      ),
    );
  }
}
