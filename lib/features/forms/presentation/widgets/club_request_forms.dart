import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../cubit/form_options_cubit.dart';
import '../cubit/form_submit_cubit.dart';
import 'club_form_fields.dart';

class ContactForm extends StatefulWidget {
  const ContactForm({super.key});

  @override
  State<ContactForm> createState() => _ContactFormState();
}

class _ContactFormState extends State<ContactForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _name = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _phone = TextEditingController();
  final TextEditingController _message = TextEditingController();
  String? _subject;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    _message.dispose();
    super.dispose();
  }

  void _clear() {
    _formKey.currentState?.reset();
    _name.clear();
    _email.clear();
    _phone.clear();
    _message.clear();
    setState(() => _subject = null);
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    return BlocProvider(
      create: (_) => FormSubmitCubit(sl()),
      child: BlocListener<FormSubmitCubit, FormSubmitState>(
        listener: (context, state) {
          if (state is FormSubmitSuccess) {
            _clear();
          }
        },
        child: BlocBuilder<FormOptionsCubit, FormOptionsState>(
          builder: (context, optionsState) {
            final subjects = optionsState is FormOptionsReady
                ? optionsState.options.contactSubjects
                : const <String>[];

            return Form(
              key: _formKey,
              child: Column(
                children: [
                  ClubTextField(
                    controller: _name,
                    label: l10n.fullName,
                    hint: l10n.fullNameHint,
                  ),
                  SizedBox(height: AppSpacing.sm),
                  ClubTextField(
                    controller: _email,
                    label: l10n.email,
                    hint: l10n.emailHint,
                    email: true,
                  ),
                  SizedBox(height: AppSpacing.sm),
                  ClubTextField(
                    controller: _phone,
                    label: l10n.phoneNumber,
                    hint: l10n.phoneHint,
                    phone: true,
                  ),
                  SizedBox(height: AppSpacing.sm),
                  ClubDropdownField(
                    label: l10n.chooseSubject,
                    value: _subject,
                    items: subjects,
                    onChanged: (value) => setState(() => _subject = value),
                  ),
                  SizedBox(height: AppSpacing.sm),
                  ClubTextField(
                    controller: _message,
                    label: l10n.yourMessage,
                    hint: l10n.messageHint,
                    maxLines: 5,
                  ),
                  SizedBox(height: AppSpacing.md),
                  FormSubmitBar(
                    label: l10n.sendMessageAction,
                    onSubmit: () {
                      if (!(_formKey.currentState?.validate() ?? false)) {
                        return;
                      }
                      context.read<FormSubmitCubit>().submit(
                        formType: 'contact',
                        lang: formLang(context),
                        fields: {
                          'full_name': _name.text.trim(),
                          'email': _email.text.trim(),
                          'phone': _phone.text.trim(),
                          'subject': _subject ?? '',
                          'message': _message.text.trim(),
                        },
                      );
                    },
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class MembershipForm extends StatefulWidget {
  const MembershipForm({super.key});

  @override
  State<MembershipForm> createState() => _MembershipFormState();
}

class _MembershipFormState extends State<MembershipForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _name = TextEditingController();
  final TextEditingController _nationalId = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _phone = TextEditingController();
  final TextEditingController _notes = TextEditingController();
  String? _type;
  DateTime? _birthDate;

  @override
  void dispose() {
    _name.dispose();
    _nationalId.dispose();
    _email.dispose();
    _phone.dispose();
    _notes.dispose();
    super.dispose();
  }

  Future<void> _pickDate() async {
    final DateTime now = DateTime.now();
    final DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _birthDate ?? DateTime(now.year - 18),
      firstDate: DateTime(1940),
      lastDate: now,
      helpText: AppLocalizations.of(context).birthDate,
    );
    if (picked != null) {
      setState(() => _birthDate = picked);
    }
  }

  String _dateLabel(AppLocalizations l10n) {
    final DateTime? date = _birthDate;
    if (date == null) {
      return l10n.birthDateHint;
    }
    final String month = date.month.toString().padLeft(2, '0');
    final String day = date.day.toString().padLeft(2, '0');
    return '${date.year}-$month-$day';
  }

  void _clear() {
    _formKey.currentState?.reset();
    _name.clear();
    _nationalId.clear();
    _email.clear();
    _phone.clear();
    _notes.clear();
    setState(() {
      _type = null;
      _birthDate = null;
    });
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    return BlocProvider(
      create: (_) => FormSubmitCubit(sl()),
      child: BlocListener<FormSubmitCubit, FormSubmitState>(
        listener: (context, state) {
          if (state is FormSubmitSuccess) {
            _clear();
          }
        },
        child: BlocBuilder<FormOptionsCubit, FormOptionsState>(
          builder: (context, optionsState) {
            final types = optionsState is FormOptionsReady
                ? optionsState.options.membershipTypes
                : const <String>[];

            return Form(
              key: _formKey,
              child: Column(
                children: [
                  ClubTextField(
                    controller: _name,
                    label: l10n.fullName,
                    hint: l10n.fullNameHint,
                  ),
                  SizedBox(height: AppSpacing.sm),
                  ClubTextField(
                    controller: _nationalId,
                    label: l10n.nationalId,
                    hint: l10n.nationalIdHint,
                    nationalId: true,
                  ),
                  SizedBox(height: AppSpacing.sm),
                  ClubTextField(
                    controller: _email,
                    label: l10n.email,
                    hint: l10n.emailHint,
                    email: true,
                  ),
                  SizedBox(height: AppSpacing.sm),
                  ClubTextField(
                    controller: _phone,
                    label: l10n.mobileNumber,
                    hint: l10n.phoneHint,
                    phone: true,
                  ),
                  SizedBox(height: AppSpacing.sm),
                  ClubDropdownField(
                    label: l10n.membershipType,
                    value: _type,
                    items: types,
                    onChanged: (value) => setState(() => _type = value),
                  ),
                  SizedBox(height: AppSpacing.sm),
                  FormField<DateTime>(
                    validator: (_) =>
                        _birthDate == null ? l10n.requiredField : null,
                    builder: (field) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.stretch,
                        children: [
                          OutlinedButton(
                            onPressed: _pickDate,
                            style: OutlinedButton.styleFrom(
                              foregroundColor: AppColors.primary,
                              padding: EdgeInsets.symmetric(
                                vertical: AppSpacing.sm,
                                horizontal: AppSpacing.md,
                              ),
                              side: const BorderSide(color: AppColors.divider),
                            ),
                            child: Align(
                              alignment: AlignmentDirectional.centerStart,
                              child: Text(
                                '${l10n.birthDate}: ${_dateLabel(l10n)}',
                              ),
                            ),
                          ),
                          if (field.errorText != null)
                            Padding(
                              padding: EdgeInsetsDirectional.only(
                                top: AppSpacing.xxs,
                                start: AppSpacing.sm,
                              ),
                              child: Text(
                                field.errorText!,
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(color: AppColors.error),
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                  SizedBox(height: AppSpacing.sm),
                  ClubTextField(
                    controller: _notes,
                    label: l10n.extraNotes,
                    hint: l10n.extraNotesHint,
                    requiredField: false,
                    maxLines: 4,
                  ),
                  SizedBox(height: AppSpacing.md),
                  FormSubmitBar(
                    label: l10n.submitMembership,
                    note: l10n.membershipPrivacyNote,
                    onSubmit: () {
                      if (!(_formKey.currentState?.validate() ?? false) ||
                          _birthDate == null) {
                        return;
                      }
                      final DateTime date = _birthDate!;
                      final String month = date.month.toString().padLeft(
                        2,
                        '0',
                      );
                      final String day = date.day.toString().padLeft(2, '0');
                      context.read<FormSubmitCubit>().submit(
                        formType: 'membership',
                        lang: formLang(context),
                        fields: {
                          'full_name': _name.text.trim(),
                          'national_id': _nationalId.text.trim(),
                          'email': _email.text.trim(),
                          'phone': _phone.text.trim(),
                          'membership_type': _type ?? '',
                          'birth_date': '${date.year}-$month-$day',
                          'notes': _notes.text.trim(),
                        },
                      );
                    },
                  ),
                ],
              ),
            );
          },
        ),
      ),
    );
  }
}

class NewsletterForm extends StatefulWidget {
  const NewsletterForm({super.key, this.onDark = false});

  final bool onDark;

  @override
  State<NewsletterForm> createState() => _NewsletterFormState();
}

class _NewsletterFormState extends State<NewsletterForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _email = TextEditingController();

  @override
  void dispose() {
    _email.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    return BlocProvider(
      create: (_) => FormSubmitCubit(sl()),
      child: BlocListener<FormSubmitCubit, FormSubmitState>(
        listener: (context, state) {
          if (state is FormSubmitSuccess) {
            _formKey.currentState?.reset();
            _email.clear();
          }
        },
        child: Form(
          key: _formKey,
          child: Column(
            children: [
              ClubTextField(
                controller: _email,
                label: l10n.email,
                hint: l10n.newsletterHint,
                email: true,
                onDark: widget.onDark,
              ),
              SizedBox(height: AppSpacing.md),
              FormSubmitBar(
                label: l10n.enableEventAlerts,
                onDark: widget.onDark,
                onSubmit: () {
                  if (!(_formKey.currentState?.validate() ?? false)) {
                    return;
                  }
                  context.read<FormSubmitCubit>().submit(
                    formType: 'newsletter',
                    lang: formLang(context),
                    fields: {'email': _email.text.trim()},
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
