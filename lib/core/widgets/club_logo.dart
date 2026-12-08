import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/app_assets.dart';
import '../theme/app_colors.dart';
import '../theme/app_text_styles.dart';

class ClubLogo extends StatelessWidget {
  const ClubLogo({
    super.key,
    this.size = 40,
    this.showTitle = false,
    this.title,
    this.onPrimary = false,
    this.titleFontSize = 16,
  });

  final double size;
  final bool showTitle;
  final String? title;
  final bool onPrimary;
  final double titleFontSize;

  @override
  Widget build(BuildContext context) {
    final Widget image = Container(
      width: size.r,
      height: size.r,
      padding: EdgeInsets.all((size * 0.08).r),
      decoration: BoxDecoration(
        color: onPrimary ? AppColors.logoBadge : AppColors.surface,
        shape: BoxShape.circle,
        border: Border.all(
          color: onPrimary
              ? AppColors.accentOnDark.withValues(alpha: 0.7)
              : AppColors.divider,
          width: 1.2,
        ),
        boxShadow: onPrimary
            ? [
                BoxShadow(
                  color: AppColors.shadow,
                  blurRadius: 6.r,
                  offset: Offset(0, 2.h),
                ),
              ]
            : null,
      ),
      child: Image.asset(
        AppAssets.logo,
        fit: BoxFit.contain,
        errorBuilder: (context, error, stackTrace) {
          return Icon(
            Icons.sports_soccer,
            size: (size * 0.55).r,
            color: AppColors.primary,
          );
        },
      ),
    );

    if (!showTitle) {
      return image;
    }

    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        image,
        SizedBox(width: 10.w),
        Flexible(
          child: Text(
            title ?? 'رياض الخبراء',
            maxLines: 1,
            overflow: TextOverflow.ellipsis,
            style: AppTextStyles.ibmPlex(
              fontSize: titleFontSize,
              fontWeight: FontWeight.w800,
              color: onPrimary
                  ? AppColors.textOnPrimary
                  : AppColors.textPrimary,
              height: 1.1,
            ),
          ),
        ),
      ],
    );
  }
}
