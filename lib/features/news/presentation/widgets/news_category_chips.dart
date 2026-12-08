import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/news_category.dart';

class NewsCategoryChips extends StatelessWidget {
  const NewsCategoryChips({
    super.key,
    required this.categories,
    required this.selectedCategoryId,
    required this.allLabel,
    required this.onSelected,
  });

  final List<NewsCategory> categories;
  final int? selectedCategoryId;
  final String allLabel;
  final ValueChanged<int?> onSelected;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 42.h,
      child: ListView(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsetsDirectional.symmetric(horizontal: AppSpacing.md),
        children: [
          _chip(
            label: allLabel,
            selected: selectedCategoryId == null,
            onTap: () => onSelected(null),
          ),
          ...categories.map(
            (category) => Padding(
              padding: EdgeInsetsDirectional.only(start: AppSpacing.xs),
              child: _chip(
                label: category.name,
                selected: selectedCategoryId == category.id,
                onTap: () => onSelected(category.id),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _chip({
    required String label,
    required bool selected,
    required VoidCallback onTap,
  }) {
    return ChoiceChip(
      label: Text(label),
      selected: selected,
      onSelected: (_) => onTap(),
      selectedColor: AppColors.primary,
      backgroundColor: AppColors.surface,
      labelStyle: AppTextStyles.ibmPlex(
        color: selected ? AppColors.textOnPrimary : AppColors.textPrimary,
        fontWeight: FontWeight.w600,
        fontSize: 12,
      ),
      side: BorderSide(color: selected ? AppColors.primary : AppColors.divider),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.circular(AppSpacing.radiusXl),
      ),
      showCheckmark: false,
    );
  }
}
