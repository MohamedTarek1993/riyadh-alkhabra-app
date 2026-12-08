import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/sports_catalog.dart';

class SportDetailCard extends StatelessWidget {
  const SportDetailCard({
    super.key,
    required this.sport,
    required this.teamsLabel,
    required this.playersLabel,
    required this.coachesLabel,
    required this.achievementsTitle,
  });

  final ClubSport sport;
  final String teamsLabel;
  final String playersLabel;
  final String coachesLabel;
  final String achievementsTitle;

  @override
  Widget build(BuildContext context) {
    return Container(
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
          Row(
            children: [
              CircleAvatar(
                radius: 18.r,
                backgroundColor: AppColors.primary.withValues(alpha: 0.16),
                child: Icon(sport.icon, color: AppColors.primary, size: 20.r),
              ),
              SizedBox(width: AppSpacing.sm),
              Expanded(
                child: Text(
                  sport.title,
                  style: Theme.of(context).textTheme.titleLarge,
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.md),
          Row(
            children: [
              Expanded(
                child: _Stat(value: '${sport.teamsCount}', label: teamsLabel),
              ),
              Expanded(
                child: _Stat(
                  value: '${sport.playersCount}',
                  label: playersLabel,
                ),
              ),
              Expanded(
                child: _Stat(
                  value: '${sport.coachesCount}',
                  label: coachesLabel,
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.md),
          Text(
            achievementsTitle,
            style: Theme.of(context).textTheme.titleMedium,
          ),
          SizedBox(height: AppSpacing.xs),
          ...sport.achievements.map(
            (item) => Padding(
              padding: EdgeInsets.only(bottom: AppSpacing.xxs),
              child: Row(
                children: [
                  Icon(
                    Icons.emoji_events_outlined,
                    size: 16.r,
                    color: AppColors.primary,
                  ),
                  SizedBox(width: AppSpacing.xs),
                  Expanded(
                    child: Text(
                      item,
                      style: Theme.of(context).textTheme.bodyMedium,
                    ),
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _Stat extends StatelessWidget {
  const _Stat({required this.value, required this.label});

  final String value;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Text(
          value,
          style: Theme.of(
            context,
          ).textTheme.headlineMedium?.copyWith(color: AppColors.primary),
        ),
        Text(label, style: Theme.of(context).textTheme.bodySmall),
      ],
    );
  }
}
