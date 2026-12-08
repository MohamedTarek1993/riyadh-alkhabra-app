import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/network_image_view.dart';
import '../../../../core/widgets/page_hero_banner.dart';
import '../../../../core/widgets/section_intro.dart';
import '../../../forms/presentation/widgets/audience_forms.dart';
import '../../../forms/presentation/widgets/form_options_host.dart';
import '../../domain/entities/job_opening.dart';
import '../cubit/jobs_cubit.dart';

class JobsPage extends StatelessWidget {
  const JobsPage({super.key});

  static Future<void> open(BuildContext context) {
    return Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => const JobsPage()));
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => JobsCubit(sl())..load()),
      ],
      child: const FormOptionsHost(child: _JobsView()),
    );
  }
}

class _JobsView extends StatelessWidget {
  const _JobsView();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.careers)),
      body: BlocBuilder<JobsCubit, JobsState>(
        builder: (context, state) {
          final List<JobOpening> jobs = state is JobsReady
              ? state.jobs
              : const [];

          return ListView(
            children: [
              PageHeroBanner(
                imageUrl: ApiEndpoints.sportsHeroImageUrl,
                badge: l10n.careers,
                title: l10n.careersTitle,
                subtitle: l10n.careersSubtitle,
              ),
              SizedBox(height: AppSpacing.lg),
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
                        l10n.leadershipBadge,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.primary,
                          fontWeight: FontWeight.w700,
                        ),
                      ),
                      SizedBox(height: AppSpacing.xxs),
                      Text(
                        l10n.leadershipName,
                        style: Theme.of(context).textTheme.titleLarge?.copyWith(
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                      Text(
                        l10n.leadershipRole,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ),
              SizedBox(height: AppSpacing.xl),
              SectionIntro(
                badge: l10n.currentOpenings,
                title: l10n.currentOpenings,
                subtitle: l10n.currentOpeningsSubtitle,
              ),
              SizedBox(height: AppSpacing.md),
              if (state is JobsLoading)
                const _JobsShimmer()
              else if (state is JobsFailure)
                Padding(
                  padding: EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    children: [
                      Text(state.message, textAlign: TextAlign.center),
                      SizedBox(height: AppSpacing.sm),
                      FilledButton(
                        onPressed: () => context.read<JobsCubit>().load(),
                        child: Text(l10n.retry),
                      ),
                    ],
                  ),
                )
              else if (jobs.isEmpty)
                Padding(
                  padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
                  child: Text(
                    l10n.emptyJobs,
                    textAlign: TextAlign.center,
                  ),
                )
              else
                Padding(
                  padding: EdgeInsetsDirectional.symmetric(
                    horizontal: AppSpacing.md,
                  ),
                  child: Column(
                    children: [
                      for (final JobOpening job in jobs) ...[
                        _JobCard(job: job),
                        SizedBox(height: AppSpacing.sm),
                      ],
                    ],
                  ),
                ),
              SizedBox(height: AppSpacing.xl),
              SectionIntro(
                badge: l10n.submitApplication,
                title: l10n.jobFormTitle,
                subtitle: l10n.jobFormSubtitle,
              ),
              SizedBox(height: AppSpacing.md),
              Padding(
                padding: EdgeInsetsDirectional.symmetric(
                  horizontal: AppSpacing.md,
                ),
                child: JobApplicationForm(
                  jobTitles: jobs.map((job) => job.title).toList(),
                ),
              ),
              SizedBox(height: AppSpacing.xxl),
            ],
          );
        },
      ),
    );
  }
}

class _JobCard extends StatelessWidget {
  const _JobCard({required this.job});

  final JobOpening job;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    return Container(
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: AppColors.divider),
      ),
      clipBehavior: Clip.antiAlias,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          if (job.imageUrl != null)
            NetworkImageView(
              url: job.imageUrl,
              width: double.infinity,
              height: 160.h,
            ),
          Padding(
            padding: EdgeInsets.all(AppSpacing.md),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text(
                  job.title,
                  style: Theme.of(context).textTheme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w800,
                  ),
                ),
                SizedBox(height: AppSpacing.xs),
                Wrap(
                  spacing: AppSpacing.xs,
                  runSpacing: AppSpacing.xs,
                  children: [
                    _Chip(label: l10n.fullTime),
                    _Chip(label: l10n.clubHeadquarters),
                  ],
                ),
                if (job.excerpt != null) ...[
                  SizedBox(height: AppSpacing.xs),
                  Text(job.excerpt!),
                ],
              ],
            ),
          ),
        ],
      ),
    );
  }
}

class _Chip extends StatelessWidget {
  const _Chip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(
        horizontal: AppSpacing.sm,
        vertical: AppSpacing.xxs,
      ),
      decoration: BoxDecoration(
        color: AppColors.primary.withValues(alpha: 0.1),
        borderRadius: BorderRadius.circular(AppSpacing.radiusSm),
      ),
      child: Text(
        label,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: AppColors.primary,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}

class _JobsShimmer extends StatelessWidget {
  const _JobsShimmer();

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.divider,
      highlightColor: AppColors.surface,
      child: Padding(
        padding: EdgeInsets.symmetric(horizontal: AppSpacing.md),
        child: Container(
          height: 120.h,
          decoration: BoxDecoration(
            color: AppColors.surface,
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          ),
        ),
      ),
    );
  }
}
