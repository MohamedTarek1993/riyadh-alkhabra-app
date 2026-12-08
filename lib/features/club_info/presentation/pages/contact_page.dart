import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/page_hero_banner.dart';
import '../../../../core/widgets/section_intro.dart';
import '../../../club_info/presentation/cubit/club_info_cubit.dart';
import '../../../club_info/presentation/widgets/club_contact_grid.dart';
import '../../../forms/presentation/widgets/club_request_forms.dart';
import '../../../forms/presentation/widgets/form_options_host.dart';

class ContactPage extends StatelessWidget {
  const ContactPage({super.key});

  static Future<void> open(BuildContext context) {
    return Navigator.of(
      context,
    ).push(MaterialPageRoute<void>(builder: (_) => const ContactPage()));
  }

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider(create: (_) => ClubInfoCubit(sl())..load()),
      ],
      child: const FormOptionsHost(child: _ContactView()),
    );
  }
}

class _ContactView extends StatelessWidget {
  const _ContactView();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    return Scaffold(
      appBar: AppBar(title: Text(l10n.contactUs)),
      body: ListView(
        children: [
          PageHeroBanner(
            imageUrl: ApiEndpoints.aboutHeroImageUrl,
            badge: l10n.hereToHelp,
            title: l10n.contactUs,
            subtitle: l10n.contactUsSubtitle,
          ),
          SizedBox(height: AppSpacing.lg),
          BlocBuilder<ClubInfoCubit, ClubInfoState>(
            builder: (context, state) {
              if (state is! ClubInfoSuccess) {
                return const SizedBox.shrink();
              }
              return ClubContactGrid(
                contact: state.profile.contact,
                addressLabel: l10n.address,
                phoneLabel: l10n.phone,
                emailLabel: l10n.email,
                hoursLabel: l10n.workingHours,
              );
            },
          ),
          SizedBox(height: AppSpacing.xl),
          SectionIntro(
            badge: l10n.sendMessage,
            title: l10n.contactFormTitle,
            subtitle: l10n.contactFormSubtitle,
          ),
          SizedBox(height: AppSpacing.md),
          Padding(
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: AppSpacing.md,
            ),
            child: const ContactForm(),
          ),
          SizedBox(height: AppSpacing.xl),
          SectionIntro(
            badge: l10n.departmentsBadge,
            title: l10n.departmentsTitle,
            subtitle: l10n.departmentsSubtitle,
          ),
          SizedBox(height: AppSpacing.md),
          Padding(
            padding: EdgeInsetsDirectional.symmetric(
              horizontal: AppSpacing.md,
            ),
            child: Column(
              children: [
                for (final _Department department in _departments(l10n)) ...[
                  _DepartmentCard(department: department),
                  SizedBox(height: AppSpacing.sm),
                ],
              ],
            ),
          ),
          SizedBox(height: AppSpacing.xxl),
        ],
      ),
    );
  }

  List<_Department> _departments(AppLocalizations l10n) {
    return [
      _Department(l10n.deptGeneral, l10n.deptGeneralBody),
      _Department(l10n.deptSports, l10n.deptSportsBody),
      _Department(l10n.deptAcademy, l10n.deptAcademyBody),
      _Department(l10n.deptStore, l10n.deptStoreBody),
      _Department(l10n.deptEvents, l10n.deptEventsBody),
      _Department(l10n.deptHr, l10n.deptHrBody),
    ];
  }
}

class _Department {
  const _Department(this.title, this.body);

  final String title;
  final String body;
}

class _DepartmentCard extends StatelessWidget {
  const _DepartmentCard({required this.department});

  final _Department department;

  @override
  Widget build(BuildContext context) {
    return Container(
      width: double.infinity,
      padding: EdgeInsets.all(AppSpacing.md),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        border: Border.all(color: AppColors.divider),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            department.title,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              color: AppColors.primary,
              fontWeight: FontWeight.w800,
              fontSize: 16.sp,
            ),
          ),
          SizedBox(height: AppSpacing.xxs),
          Text(department.body, style: Theme.of(context).textTheme.bodyMedium),
        ],
      ),
    );
  }
}
