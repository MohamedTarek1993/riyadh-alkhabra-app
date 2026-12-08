import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../data/memberships_catalog.dart';

class MembershipComparisonTable extends StatelessWidget {
  const MembershipComparisonTable({
    super.key,
    required this.packages,
    required this.rows,
    required this.featureLabel,
  });

  final List<MembershipPackage> packages;
  final List<MembershipComparisonRow> rows;
  final String featureLabel;

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      padding: EdgeInsetsDirectional.symmetric(horizontal: AppSpacing.md),
      child: Container(
        decoration: BoxDecoration(
          color: AppColors.surface,
          borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
          border: Border.all(color: AppColors.divider),
        ),
        child: DataTable(
          headingRowColor: WidgetStatePropertyAll(
            AppColors.primary.withValues(alpha: 0.06),
          ),
          columnSpacing: AppSpacing.md,
          columns: [
            DataColumn(
              label: SizedBox(
                width: 120.w,
                child: Text(
                  featureLabel,
                  style: Theme.of(context).textTheme.labelLarge,
                ),
              ),
            ),
            ...packages.map(
              (package) => DataColumn(
                label: SizedBox(
                  width: 88.w,
                  child: Text(
                    package.title,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.labelMedium?.copyWith(
                      color: AppColors.membershipGradient(package.id).first,
                      fontWeight: FontWeight.w700,
                    ),
                  ),
                ),
              ),
            ),
          ],
          rows: [
            for (final MembershipComparisonRow row in rows)
              DataRow(
                cells: [
                  DataCell(
                    SizedBox(
                      width: 120.w,
                      child: Text(
                        row.feature,
                        style: Theme.of(context).textTheme.bodySmall?.copyWith(
                          color: AppColors.textPrimary,
                        ),
                      ),
                    ),
                  ),
                  ...row.values.map(
                    (value) =>
                        DataCell(Center(child: _CellValue(value: value))),
                  ),
                ],
              ),
          ],
        ),
      ),
    );
  }
}

class _CellValue extends StatelessWidget {
  const _CellValue({required this.value});

  final String value;

  @override
  Widget build(BuildContext context) {
    if (value == '✓') {
      return Icon(Icons.check_circle, color: AppColors.primary, size: 18.r);
    }
    if (value.isEmpty) {
      return Icon(Icons.remove, color: AppColors.textMuted, size: 16.r);
    }
    return Text(
      value,
      textAlign: TextAlign.center,
      style: Theme.of(context).textTheme.bodySmall?.copyWith(
        color: AppColors.textPrimary,
        fontWeight: FontWeight.w700,
      ),
    );
  }
}
