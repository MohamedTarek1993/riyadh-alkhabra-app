import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/home_feed.dart';

class HomeMembershipsSection extends StatelessWidget {
  const HomeMembershipsSection({super.key, required this.plans, this.onTap});

  final List<MembershipPlan> plans;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 190.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsetsDirectional.symmetric(horizontal: AppSpacing.md),
        itemCount: plans.length,
        separatorBuilder: (context, index) => SizedBox(width: AppSpacing.sm),
        itemBuilder: (context, index) {
          final MembershipPlan plan = plans[index];
          final bool gold = plan.id == 'gold';
          return InkWell(
            onTap: onTap,
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            child: Container(
              width: 210.w,
              padding: EdgeInsets.all(AppSpacing.md),
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                  colors: AppColors.membershipGradient(plan.id),
                ),
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                border: Border.all(
                  color: AppColors.surface.withValues(alpha: 0.18),
                ),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    plan.title,
                    style: Theme.of(context).textTheme.titleMedium?.copyWith(
                      color: AppColors.textOnPrimary,
                    ),
                  ),
                  SizedBox(height: AppSpacing.xxs),
                  Text(
                    plan.priceLabel,
                    style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: gold
                          ? AppColors.secondary
                          : AppColors.membershipGoldAccent,
                    ),
                  ),
                  SizedBox(height: AppSpacing.sm),
                  ...plan.perks
                      .take(3)
                      .map(
                        (perk) => Padding(
                          padding: EdgeInsets.only(bottom: 4.h),
                          child: Text(
                            '• $perk',
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: Theme.of(context).textTheme.bodySmall
                                ?.copyWith(
                                  color: AppColors.textOnPrimary.withValues(
                                    alpha: 0.88,
                                  ),
                                ),
                          ),
                        ),
                      ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
