import 'package:flutter/material.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/memberships_catalog.dart';

class MembershipFaqList extends StatelessWidget {
  const MembershipFaqList({super.key, required this.faqs});

  final List<MembershipFaq> faqs;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.symmetric(horizontal: AppSpacing.md),
      child: Column(
        children: [
          for (final MembershipFaq faq in faqs)
            Padding(
              padding: EdgeInsets.only(bottom: AppSpacing.sm),
              child: DecoratedBox(
                decoration: BoxDecoration(
                  color: AppColors.surface,
                  borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                  border: Border.all(color: AppColors.divider),
                ),
                child: Theme(
                  data: Theme.of(
                    context,
                  ).copyWith(dividerColor: AppColors.surface),
                  child: ExpansionTile(
                    tilePadding: EdgeInsetsDirectional.symmetric(
                      horizontal: AppSpacing.md,
                    ),
                    childrenPadding: EdgeInsetsDirectional.fromSTEB(
                      AppSpacing.md,
                      0,
                      AppSpacing.md,
                      AppSpacing.md,
                    ),
                    iconColor: AppColors.primary,
                    collapsedIconColor: AppColors.textMuted,
                    title: Text(
                      faq.question,
                      style: Theme.of(context).textTheme.titleMedium,
                    ),
                    children: [
                      Text(
                        faq.answer,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                    ],
                  ),
                ),
              ),
            ),
        ],
      ),
    );
  }
}
