import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../cubit/form_options_cubit.dart';
import '../cubit/form_submit_cubit.dart';
import 'club_form_fields.dart';

class SurveyForm extends StatefulWidget {
  const SurveyForm({super.key});

  @override
  State<SurveyForm> createState() => _SurveyFormState();
}

class _SurveyFormState extends State<SurveyForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _name = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _improvement = TextEditingController();
  String? _rating;
  String? _favorite;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _improvement.dispose();
    super.dispose();
  }

  void _clear() {
    _formKey.currentState?.reset();
    _name.clear();
    _email.clear();
    _improvement.clear();
    setState(() {
      _rating = null;
      _favorite = null;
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
            final ratings = optionsState is FormOptionsReady
                ? optionsState.options.surveyRatings
                : const <String>[];
            final favorites = optionsState is FormOptionsReady
                ? optionsState.options.surveyFavorites
                : const <String>[];

            return Form(
              key: _formKey,
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.stretch,
                children: [
                  ClubTextField(
                    controller: _name,
                    label: l10n.surveyNameOptional,
                    hint: l10n.surveyNameHint,
                    requiredField: false,
                  ),
                  SizedBox(height: AppSpacing.sm),
                  ClubTextField(
                    controller: _email,
                    label: l10n.email,
                    hint: l10n.emailHint,
                    email: true,
                  ),
                  SizedBox(height: AppSpacing.md),
                  Text(
                    l10n.surveySatisfaction,
                    style: Theme.of(context).textTheme.titleMedium,
                  ),
                  SizedBox(height: AppSpacing.xs),
                  FormField<String>(
                    validator: (_) =>
                        _rating == null ? l10n.requiredField : null,
                    builder: (field) {
                      return Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Wrap(
                            spacing: AppSpacing.xs,
                            runSpacing: AppSpacing.xs,
                            children: [
                              for (final String rating in ratings)
                                ChoiceChip(
                                  label: Text(rating),
                                  selected: _rating == rating,
                                  onSelected: (_) {
                                    setState(() => _rating = rating);
                                    field.didChange(rating);
                                  },
                                ),
                            ],
                          ),
                          if (field.errorText != null)
                            Padding(
                              padding: EdgeInsets.only(top: AppSpacing.xxs),
                              child: Text(
                                field.errorText!,
                                style: Theme.of(context).textTheme.bodySmall
                                    ?.copyWith(
                                      color: Theme.of(context).colorScheme.error,
                                    ),
                              ),
                            ),
                        ],
                      );
                    },
                  ),
                  SizedBox(height: AppSpacing.sm),
                  ClubDropdownField(
                    label: l10n.surveyLike,
                    value: _favorite,
                    items: favorites,
                    onChanged: (value) => setState(() => _favorite = value),
                  ),
                  SizedBox(height: AppSpacing.sm),
                  ClubTextField(
                    controller: _improvement,
                    label: l10n.surveyImprove,
                    hint: l10n.surveyImproveHint,
                    maxLines: 4,
                  ),
                  SizedBox(height: AppSpacing.md),
                  FormSubmitBar(
                    label: l10n.submitSurvey,
                    note: l10n.surveyPrivacyNote,
                    onSubmit: () {
                      if (!(_formKey.currentState?.validate() ?? false)) {
                        return;
                      }
                      context.read<FormSubmitCubit>().submit(
                        formType: 'survey',
                        lang: formLang(context),
                        fields: {
                          'name': _name.text.trim(),
                          'email': _email.text.trim(),
                          'satisfaction': _rating ?? '',
                          'favorite': _favorite ?? '',
                          'improvement': _improvement.text.trim(),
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

class JobApplicationForm extends StatefulWidget {
  const JobApplicationForm({super.key, this.jobTitles = const []});

  final List<String> jobTitles;

  @override
  State<JobApplicationForm> createState() => _JobApplicationFormState();
}

class _JobApplicationFormState extends State<JobApplicationForm> {
  final GlobalKey<FormState> _formKey = GlobalKey<FormState>();
  final TextEditingController _name = TextEditingController();
  final TextEditingController _email = TextEditingController();
  final TextEditingController _phone = TextEditingController();
  final TextEditingController _about = TextEditingController();
  String? _job;
  String? _experience;

  @override
  void dispose() {
    _name.dispose();
    _email.dispose();
    _phone.dispose();
    _about.dispose();
    super.dispose();
  }

  void _clear() {
    _formKey.currentState?.reset();
    _name.clear();
    _email.clear();
    _phone.clear();
    _about.clear();
    setState(() {
      _job = null;
      _experience = null;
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
            final options = optionsState is FormOptionsReady
                ? optionsState.options
                : null;
            final List<String> titles = widget.jobTitles.isNotEmpty
                ? widget.jobTitles
                : (options?.jobTitles ?? const []);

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
                    label: l10n.desiredJob,
                    value: _job,
                    items: titles,
                    onChanged: (value) => setState(() => _job = value),
                  ),
                  SizedBox(height: AppSpacing.sm),
                  ClubDropdownField(
                    label: l10n.yearsExperience,
                    value: _experience,
                    items: options?.experienceLevels ?? const [],
                    onChanged: (value) => setState(() => _experience = value),
                  ),
                  SizedBox(height: AppSpacing.sm),
                  ClubTextField(
                    controller: _about,
                    label: l10n.aboutYou,
                    hint: l10n.aboutYouHint,
                    maxLines: 5,
                  ),
                  SizedBox(height: AppSpacing.md),
                  FormSubmitBar(
                    label: l10n.submitApplication,
                    onSubmit: () {
                      if (!(_formKey.currentState?.validate() ?? false)) {
                        return;
                      }
                      context.read<FormSubmitCubit>().submit(
                        formType: 'job',
                        lang: formLang(context),
                        fields: {
                          'full_name': _name.text.trim(),
                          'email': _email.text.trim(),
                          'phone': _phone.text.trim(),
                          'job_title': _job ?? '',
                          'experience': _experience ?? '',
                          'about': _about.text.trim(),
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
