import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:google_fonts/google_fonts.dart';

import 'app_colors.dart';

abstract final class AppTextStyles {
  static TextStyle ibmPlex({
    double fontSize = 14,
    FontWeight fontWeight = FontWeight.w400,
    Color color = AppColors.textPrimary,
    double? height,
    double? letterSpacing,
  }) {
    return GoogleFonts.ibmPlexSansArabic(
      fontSize: fontSize.sp,
      fontWeight: fontWeight,
      color: color,
      height: height,
      letterSpacing: letterSpacing,
    );
  }

  static TextTheme textTheme({required Brightness brightness}) {
    final Color primaryText = brightness == Brightness.dark
        ? AppColors.textOnPrimary
        : AppColors.textPrimary;
    final Color secondaryText = brightness == Brightness.dark
        ? AppColors.accentOnDark
        : AppColors.textSecondary;

    return TextTheme(
      displayLarge: ibmPlex(
        fontSize: 26,
        fontWeight: FontWeight.w800,
        color: primaryText,
        height: 1.25,
      ),
      headlineMedium: ibmPlex(
        fontSize: 20,
        fontWeight: FontWeight.w700,
        color: primaryText,
        height: 1.3,
      ),
      titleLarge: ibmPlex(
        fontSize: 17,
        fontWeight: FontWeight.w700,
        color: primaryText,
        height: 1.35,
      ),
      titleMedium: ibmPlex(
        fontSize: 15,
        fontWeight: FontWeight.w600,
        color: primaryText,
        height: 1.35,
      ),
      bodyLarge: ibmPlex(fontSize: 14.5, color: primaryText, height: 1.55),
      bodyMedium: ibmPlex(fontSize: 13, color: secondaryText, height: 1.55),
      bodySmall: ibmPlex(
        fontSize: 11.5,
        color: AppColors.textMuted,
        height: 1.4,
      ),
      labelLarge: ibmPlex(
        fontSize: 13,
        fontWeight: FontWeight.w700,
        color: primaryText,
      ),
      labelMedium: ibmPlex(
        fontSize: 12,
        fontWeight: FontWeight.w600,
        color: secondaryText,
      ),
    );
  }
}
