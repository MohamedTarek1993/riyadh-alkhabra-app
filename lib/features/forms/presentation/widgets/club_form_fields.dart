import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/saudi_contact.dart';
import '../cubit/form_submit_cubit.dart';

String formLang(BuildContext context) {
  return Localizations.localeOf(context).languageCode == 'en' ? 'en' : 'ar';
}

InputDecoration clubFieldDecoration(
  BuildContext context, {
  required String label,
  String? hint,
  bool onDark = false,
}) {
  final Color fill = onDark
      ? AppColors.surface.withValues(alpha: 0.12)
      : AppColors.surface;
  final Color border = onDark
      ? AppColors.textOnPrimary.withValues(alpha: 0.35)
      : AppColors.divider;
  final Color text = onDark ? AppColors.textOnPrimary : AppColors.textPrimary;

  return InputDecoration(
    labelText: label,
    hintText: hint,
    filled: true,
    fillColor: fill,
    labelStyle: TextStyle(color: text.withValues(alpha: 0.9), fontSize: 13.sp),
    hintStyle: TextStyle(color: text.withValues(alpha: 0.55), fontSize: 13.sp),
    contentPadding: EdgeInsets.symmetric(
      horizontal: AppSpacing.md,
      vertical: AppSpacing.sm,
    ),
    border: OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      borderSide: BorderSide(color: border),
    ),
    enabledBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      borderSide: BorderSide(color: border),
    ),
    focusedBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      borderSide: BorderSide(
        color: onDark ? AppColors.accentOnDark : AppColors.primary,
        width: 1.4,
      ),
    ),
    errorBorder: OutlineInputBorder(
      borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
      borderSide: const BorderSide(color: AppColors.error),
    ),
  );
}

class ClubTextField extends StatelessWidget {
  const ClubTextField({
    super.key,
    required this.controller,
    required this.label,
    this.hint,
    this.requiredField = true,
    this.email = false,
    this.phone = false,
    this.nationalId = false,
    this.maxLines = 1,
    this.onDark = false,
  });

  final TextEditingController controller;
  final String label;
  final String? hint;
  final bool requiredField;
  final bool email;
  final bool phone;
  final bool nationalId;
  final int maxLines;
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    return TextFormField(
      controller: controller,
      maxLines: maxLines,
      keyboardType: email
          ? TextInputType.emailAddress
          : phone || nationalId
          ? TextInputType.phone
          : maxLines > 1
          ? TextInputType.multiline
          : TextInputType.text,
      style: TextStyle(
        color: onDark ? AppColors.textOnPrimary : AppColors.textPrimary,
        fontSize: 14.sp,
      ),
      cursorColor: onDark ? AppColors.accentOnDark : AppColors.primary,
      decoration: clubFieldDecoration(
        context,
        label: label,
        hint: hint,
        onDark: onDark,
      ),
      validator: (value) {
        final String text = value?.trim() ?? '';
        if (requiredField && text.isEmpty) {
          return l10n.requiredField;
        }
        if (email &&
            text.isNotEmpty &&
            !RegExp(r'^[^@\s]+@[^@\s]+\.[^@\s]+$').hasMatch(text)) {
          return l10n.invalidEmail;
        }
        if (phone && text.isNotEmpty && normalizeSaudiMobile(text) == null) {
          return l10n.invalidPhone;
        }
        if (nationalId && text.isNotEmpty && !isSaudiNationalId(text)) {
          return l10n.invalidNationalId;
        }
        return null;
      },
    );
  }
}

class ClubDropdownField extends StatelessWidget {
  const ClubDropdownField({
    super.key,
    required this.label,
    required this.value,
    required this.items,
    required this.onChanged,
    this.onDark = false,
  });

  final String label;
  final String? value;
  final List<String> items;
  final ValueChanged<String?> onChanged;
  final bool onDark;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);
    final String? selected = items.contains(value) ? value : null;

    return DropdownButtonFormField<String>(
      key: ValueKey<String>('$label-${selected ?? ''}-${items.length}'),
      initialValue: selected,
      isExpanded: true,
      dropdownColor: AppColors.surface,
      style: TextStyle(color: AppColors.textPrimary, fontSize: 14.sp),
      decoration: clubFieldDecoration(context, label: label, onDark: onDark),
      items: [
        for (final String item in items)
          DropdownMenuItem<String>(value: item, child: Text(item)),
      ],
      onChanged: onChanged,
      validator: (selectedValue) {
        if (selectedValue == null || selectedValue.isEmpty) {
          return l10n.requiredField;
        }
        return null;
      },
    );
  }
}

class FormSubmitBar extends StatelessWidget {
  const FormSubmitBar({
    super.key,
    required this.label,
    required this.onSubmit,
    this.onDark = false,
    this.note,
  });

  final String label;
  final VoidCallback onSubmit;
  final bool onDark;
  final String? note;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    return BlocBuilder<FormSubmitCubit, FormSubmitState>(
      builder: (context, state) {
        final bool sending = state is FormSubmitSending;
        return Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (state is FormSubmitSuccess) ...[
              Container(
                padding: EdgeInsets.all(AppSpacing.sm),
                decoration: BoxDecoration(
                  color: onDark
                      ? AppColors.surface.withValues(alpha: 0.16)
                      : AppColors.primary.withValues(alpha: 0.1),
                  borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
                ),
                child: Text(
                  l10n.formSentBody,
                  textAlign: TextAlign.center,
                  style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                    color: onDark ? AppColors.textOnPrimary : AppColors.primary,
                    fontWeight: FontWeight.w700,
                  ),
                ),
              ),
              SizedBox(height: AppSpacing.sm),
            ],
            if (state is FormSubmitFailure) ...[
              Text(
                state.message,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                  color: onDark ? AppColors.accentOnDark : AppColors.error,
                ),
              ),
              SizedBox(height: AppSpacing.sm),
            ],
            if (note != null) ...[
              Text(
                note!,
                textAlign: TextAlign.center,
                style: Theme.of(context).textTheme.bodySmall?.copyWith(
                  color: onDark
                      ? AppColors.textOnPrimary.withValues(alpha: 0.8)
                      : AppColors.textMuted,
                ),
              ),
              SizedBox(height: AppSpacing.sm),
            ],
            FilledButton(
              onPressed: sending ? null : onSubmit,
              style: FilledButton.styleFrom(
                backgroundColor: onDark ? AppColors.surface : AppColors.primary,
                foregroundColor: onDark
                    ? AppColors.secondary
                    : AppColors.textOnPrimary,
                padding: EdgeInsets.symmetric(vertical: AppSpacing.sm),
              ),
              child: sending
                  ? SizedBox(
                      width: 18.r,
                      height: 18.r,
                      child: CircularProgressIndicator(
                        strokeWidth: 2,
                        color: onDark ? AppColors.secondary : AppColors.surface,
                      ),
                    )
                  : Text(label),
            ),
          ],
        );
      },
    );
  }
}
