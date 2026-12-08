import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/home_feed.dart';

class HomeTeamsSection extends StatelessWidget {
  const HomeTeamsSection({
    super.key,
    required this.teams,
    required this.subtitle,
    this.onTap,
  });

  final List<SportTeamItem> teams;
  final String subtitle;
  final VoidCallback? onTap;

  IconData _iconFor(String key) {
    return switch (key) {
      'groups' => Icons.groups_2_outlined,
      'person' => Icons.person_outline,
      'school' => Icons.school_outlined,
      _ => Icons.sports_soccer,
    };
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: EdgeInsetsDirectional.symmetric(horizontal: AppSpacing.md),
          child: Text(subtitle, style: Theme.of(context).textTheme.bodyMedium),
        ),
        SizedBox(height: AppSpacing.sm),
        SizedBox(
          height: 118.h,
          child: ListView.separated(
            scrollDirection: Axis.horizontal,
            padding: EdgeInsetsDirectional.symmetric(horizontal: AppSpacing.md),
            itemCount: teams.length,
            separatorBuilder: (context, index) =>
                SizedBox(width: AppSpacing.sm),
            itemBuilder: (context, index) {
              final SportTeamItem team = teams[index];
              return InkWell(
                onTap: onTap,
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                child: Container(
                  width: 140.w,
                  padding: EdgeInsets.all(AppSpacing.sm),
                  decoration: BoxDecoration(
                    color: AppColors.surface,
                    borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                    border: Border.all(color: AppColors.divider),
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CircleAvatar(
                        radius: 18.r,
                        backgroundColor: AppColors.primary.withValues(
                          alpha: 0.08,
                        ),
                        child: Icon(
                          _iconFor(team.icon),
                          color: AppColors.primary,
                          size: 20.r,
                        ),
                      ),
                      const Spacer(),
                      Text(
                        team.title,
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleMedium,
                      ),
                      Text(
                        team.subtitle,
                        style: Theme.of(context).textTheme.bodySmall,
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }
}
