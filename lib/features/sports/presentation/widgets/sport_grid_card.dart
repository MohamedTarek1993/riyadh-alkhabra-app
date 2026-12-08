import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/sports_catalog.dart';

class SportGridCard extends StatelessWidget {
  const SportGridCard({
    super.key,
    required this.sport,
    required this.selected,
    required this.onTap,
  });

  final ClubSport sport;
  final bool selected;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      child: Ink(
        padding: EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: selected ? AppColors.primary : AppColors.surface,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          border: Border.all(
            color: selected ? AppColors.accentOnDark : AppColors.divider,
          ),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CircleAvatar(
              radius: 20.r,
              backgroundColor: selected
                  ? AppColors.surface.withValues(alpha: 0.18)
                  : AppColors.primary.withValues(alpha: 0.08),
              child: Icon(
                sport.icon,
                color: selected ? AppColors.textOnPrimary : AppColors.primary,
                size: 22.r,
              ),
            ),
            const Spacer(),
            Text(
              sport.title,
              maxLines: 1,
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: selected
                    ? AppColors.textOnPrimary
                    : AppColors.textPrimary,
              ),
            ),
            Text(
              sport.teamsLabel,
              style: Theme.of(context).textTheme.bodySmall?.copyWith(
                color: selected ? AppColors.accentOnDark : AppColors.textMuted,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
