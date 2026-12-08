import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../home/domain/entities/home_feed.dart';

class ClubContactGrid extends StatelessWidget {
  const ClubContactGrid({
    super.key,
    required this.contact,
    required this.addressLabel,
    required this.phoneLabel,
    required this.emailLabel,
    required this.hoursLabel,
  });

  final ContactInfo contact;
  final String addressLabel;
  final String phoneLabel;
  final String emailLabel;
  final String hoursLabel;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: EdgeInsetsDirectional.symmetric(horizontal: AppSpacing.md),
      child: Column(
        children: [
          _ContactCard(
            icon: Icons.location_on_outlined,
            label: addressLabel,
            value: contact.address,
          ),
          SizedBox(height: AppSpacing.sm),
          _ContactCard(
            icon: Icons.phone_outlined,
            label: phoneLabel,
            value: contact.phone,
            onTap: () => _launch('tel:${_digits(contact.phone)}'),
          ),
          SizedBox(height: AppSpacing.sm),
          _ContactCard(
            icon: Icons.email_outlined,
            label: emailLabel,
            value: contact.email,
            onTap: () => _launch('mailto:${contact.email}'),
          ),
          SizedBox(height: AppSpacing.sm),
          _ContactCard(
            icon: Icons.access_time,
            label: hoursLabel,
            value: contact.hours,
          ),
        ],
      ),
    );
  }

  static String _digits(String phone) {
    return phone.replaceAll(RegExp(r'[^\d+]'), '');
  }

  static Future<void> _launch(String url) {
    return launchUrl(Uri.parse(url), mode: LaunchMode.externalApplication);
  }
}

class _ContactCard extends StatelessWidget {
  const _ContactCard({
    required this.icon,
    required this.label,
    required this.value,
    this.onTap,
  });

  final IconData icon;
  final String label;
  final String value;
  final VoidCallback? onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.surface,
      borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
      child: InkWell(
        onTap: onTap,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        child: Container(
          width: double.infinity,
          padding: EdgeInsets.all(AppSpacing.md),
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            border: Border.all(color: AppColors.divider),
          ),
          child: Row(
            children: [
              Container(
                width: 40.r,
                height: 40.r,
                decoration: BoxDecoration(
                  color: AppColors.primary.withValues(alpha: 0.16),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                ),
                child: Icon(icon, color: AppColors.primary, size: 20.r),
              ),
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
                    Text(value, style: Theme.of(context).textTheme.titleMedium),
                  ],
                ),
              ),
              if (onTap != null)
                Icon(Icons.open_in_new, color: AppColors.textMuted, size: 18.r),
            ],
          ),
        ),
      ),
    );
  }
}
