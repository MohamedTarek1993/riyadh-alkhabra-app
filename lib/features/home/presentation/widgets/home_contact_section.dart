import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../domain/entities/home_feed.dart';

class HomeContactSection extends StatelessWidget {
  const HomeContactSection({
    super.key,
    required this.contact,
    required this.onMessage,
  });

  final ContactInfo contact;
  final VoidCallback onMessage;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    return Padding(
      padding: EdgeInsetsDirectional.symmetric(horizontal: AppSpacing.md),
      child: Container(
        width: double.infinity,
        padding: EdgeInsets.all(AppSpacing.md),
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          border: Border.all(color: AppColors.divider),
        ),
        child: Column(
          children: [
            _row(
              context,
              Icons.location_on_outlined,
              l10n.address,
              contact.address,
            ),
            SizedBox(height: AppSpacing.sm),
            _row(context, Icons.phone_outlined, l10n.phone, contact.phone),
            SizedBox(height: AppSpacing.sm),
            _row(context, Icons.email_outlined, l10n.email, contact.email),
            SizedBox(height: AppSpacing.sm),
            _row(context, Icons.access_time, l10n.workingHours, contact.hours),
            SizedBox(height: AppSpacing.md),
            SizedBox(
              width: double.infinity,
              child: FilledButton(
                onPressed: onMessage,
                child: Text(l10n.sendMessage),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _row(BuildContext context, IconData icon, String label, String value) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: AppColors.primary, size: 20.r),
        SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: AppColors.textMuted,
                  fontWeight: FontWeight.w600,
                ),
              ),
              Text(value),
            ],
          ),
        ),
      ],
    );
  }
}
