import 'package:flutter/material.dart';

import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/page_hero_banner.dart';
import '../../../../core/widgets/section_intro.dart';
import '../../../forms/presentation/widgets/audience_forms.dart';
import '../../../forms/presentation/widgets/form_options_host.dart';

class SurveysPage extends StatelessWidget {
  const SurveysPage({super.key});

  static Future<void> open(BuildContext context) {
    return Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => const SurveysPage()));
  }

  @override
  Widget build(BuildContext context) {
    return const FormOptionsHost(child: _SurveysView());
  }
}

class _SurveysView extends StatelessWidget {
  const _SurveysView();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.surveys)),
      body: ListView(
        children: [
          PageHeroBanner(
            imageUrl: ApiEndpoints.eventsHeroImageUrl,
            badge: l10n.surveys,
            title: l10n.surveyPageTitle,
            subtitle: l10n.surveyPageSubtitle,
          ),
          SizedBox(height: AppSpacing.lg),
          SectionIntro(
            badge: l10n.membershipFaqBadge,
            title: l10n.surveyFaqTitle,
            subtitle: l10n.surveyFaqSubtitle,
          ),
          SizedBox(height: AppSpacing.md),
          Padding(
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: AppSpacing.md,
            ),
            child: Container(
              width: double.infinity,
              padding: EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                border: Border.all(color: AppColors.divider),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    l10n.surveyFaqQuestion,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      fontWeight: FontWeight.w800,
                    ),
                  ),
                  SizedBox(height: AppSpacing.xs),
                  Text(l10n.surveyFaqAnswer),
                ],
              ),
            ),
          ),
          SizedBox(height: AppSpacing.xl),
          SectionIntro(
            badge: l10n.surveys,
            title: l10n.surveyFormTitle,
            subtitle: l10n.surveyFormSubtitle,
          ),
          SizedBox(height: AppSpacing.md),
          Padding(
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: AppSpacing.md,
            ),
            child: const SurveyForm(),
          ),
          SizedBox(height: AppSpacing.xxl),
        ],
      ),
    );
  }
}
