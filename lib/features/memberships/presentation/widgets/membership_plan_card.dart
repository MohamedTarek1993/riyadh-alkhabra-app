import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/memberships_catalog.dart';

class MembershipPlanCard extends StatelessWidget {
  const MembershipPlanCard({
    super.key,
    required this.package,
    required this.subscribeLabel,
    required this.onSubscribe,
  });

  final MembershipPackage package;
  final String subscribeLabel;
  final VoidCallback onSubscribe;

  @override
  Widget build(BuildContext context) {
    final bool gold = package.id == 'gold';
    final Color onCard = AppColors.textOnPrimary;
    final Color accent = gold
        ? AppColors.secondary
        : AppColors.membershipGoldAccent;

    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        gradient: LinearGradient(
          begin: Alignment.topLeft,
          end: Alignment.bottomRight,
          colors: AppColors.membershipGradient(package.id),
        ),
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: AppColors.surface.withValues(alpha: 0.18)),
        boxShadow: [
          BoxShadow(
            color: AppColors.shadow,
            blurRadius: AppSpacing.cardElevationBlur,
            offset: Offset(0, 4.h),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            package.title,
            style: Theme.of(
              context,
            ).textTheme.titleLarge?.copyWith(color: onCard),
          ),
          SizedBox(height: AppSpacing.xs),
          Row(
            crossAxisAlignment: CrossAxisAlignment.end,
            children: [
              Text(
                package.price,
                style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                  color: gold ? AppColors.secondary : accent,
                  fontSize: 28.sp,
                ),
              ),
              SizedBox(width: AppSpacing.xs),
              Padding(
                padding: EdgeInsets.only(bottom: 4.h),
                child: Text(
                  package.priceUnit,
                  style: Theme.of(context).textTheme.bodySmall?.copyWith(
                    color: onCard.withValues(alpha: 0.85),
                  ),
                ),
              ),
            ],
          ),
          SizedBox(height: AppSpacing.md),
          ...package.perks.map(
            (perk) => Padding(
              padding: EdgeInsets.only(bottom: AppSpacing.xs),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Icon(
                    Icons.check,
                    size: 16.r,
                    color: gold
                        ? AppColors.secondary
                        : AppColors.membershipGoldAccent,
                  ),
                  SizedBox(width: AppSpacing.xs),
                  Expanded(
                    child: Text(
                      perk,
                      style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                        color: onCard.withValues(alpha: 0.92),
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
          SizedBox(height: AppSpacing.sm),
          SizedBox(
            width: double.infinity,
            child: FilledButton(
              onPressed: onSubscribe,
              style: FilledButton.styleFrom(
                backgroundColor: gold
                    ? AppColors.secondary
                    : AppColors.membershipGoldAccent,
                foregroundColor: gold
                    ? AppColors.textOnPrimary
                    : AppColors.secondary,
              ),
              child: Text(subscribeLabel),
            ),
          ),
        ],
      ),
    );
  }
}
