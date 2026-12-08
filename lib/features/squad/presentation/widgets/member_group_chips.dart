import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/theme/app_text_styles.dart';
import '../../domain/entities/member_group.dart';

class MemberGroupChips extends StatelessWidget {
  const MemberGroupChips({
    super.key,
    required this.groups,
    required this.selectedGroupId,
    required this.allLabel,
    required this.onSelected,
  });

  final List<MemberGroup> groups;
  final int? selectedGroupId;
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
            selected: selectedGroupId == null,
            onTap: () => onSelected(null),
          ),
          ...groups.map(
            (group) => Padding(
              padding: EdgeInsetsDirectional.only(start: AppSpacing.xs),
              child: _chip(
                label: group.name,
                selected: selectedGroupId == group.id,
                onTap: () => onSelected(group.id),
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
