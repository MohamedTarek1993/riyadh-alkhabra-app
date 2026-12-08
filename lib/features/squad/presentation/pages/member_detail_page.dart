import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/network_image_view.dart';
import '../cubit/squad_detail_cubit.dart';

class MemberDetailPage extends StatelessWidget {
  const MemberDetailPage({super.key, required this.memberId});

  final int memberId;

  static Future<void> open(BuildContext context, int memberId) {
    return Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => MemberDetailPage(memberId: memberId),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SquadDetailCubit(sl())..load(memberId),
      child: _MemberDetailView(memberId: memberId),
    );
  }
}

class _MemberDetailView extends StatelessWidget {
  const _MemberDetailView({required this.memberId});

  final int memberId;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    return Scaffold(
      body: BlocBuilder<SquadDetailCubit, SquadDetailState>(
        builder: (context, state) {
          return switch (state) {
            SquadDetailInitial() || SquadDetailLoading() => CustomScrollView(
              slivers: [
                SliverAppBar(pinned: true, title: Text(l10n.squad)),
                const SliverFillRemaining(child: _DetailShimmer()),
              ],
            ),
            SquadDetailError(:final message) => Center(
              child: Padding(
                padding: EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(message, textAlign: TextAlign.center),
                    SizedBox(height: AppSpacing.md),
                    FilledButton(
                      onPressed: () =>
                          context.read<SquadDetailCubit>().load(memberId),
                      child: Text(l10n.retry),
                    ),
                  ],
                ),
              ),
            ),
            SquadDetailSuccess(:final member) => CustomScrollView(
              slivers: [
                SliverAppBar(
                  pinned: true,
                  expandedHeight: 280.h,
                  backgroundColor: AppColors.primary,
                  actions: [
                    IconButton(
                      tooltip: l10n.share,
                      onPressed: () {
                        SharePlus.instance.share(
                          ShareParams(
                            text: '${member.name}\n${member.link}',
                            subject: member.name,
                          ),
                        );
                      },
                      icon: const Icon(Icons.share_outlined),
                    ),
                  ],
                  flexibleSpace: FlexibleSpaceBar(
                    background: ColoredBox(
                      color: AppColors.primary,
                      child: NetworkImageView(
                        url: member.imageUrl,
                        fit: BoxFit.contain,
                      ),
                    ),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.all(AppSpacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(
                          member.name,
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        if (member.membershipType != null) ...[
                          SizedBox(height: AppSpacing.xs),
                          Container(
                            padding: EdgeInsetsDirectional.symmetric(
                              horizontal: AppSpacing.sm,
                              vertical: AppSpacing.xxs,
                            ),
                            decoration: BoxDecoration(
                              color: AppColors.primary.withValues(alpha: 0.15),
                              borderRadius: BorderRadius.circular(
                                AppSpacing.radiusSm,
                              ),
                            ),
                            child: Text(
                              member.membershipType!,
                              style: Theme.of(context).textTheme.labelLarge
                                  ?.copyWith(color: AppColors.primary),
                            ),
                          ),
                        ],
                        SizedBox(height: AppSpacing.md),
                        if (member.bioHtml.trim().isEmpty)
                          Text(
                            l10n.noMemberBio,
                            style: Theme.of(context).textTheme.bodyMedium,
                          )
                        else
                          HtmlWidget(
                            member.bioHtml,
                            textStyle: Theme.of(context).textTheme.bodyLarge,
                          ),
                        SizedBox(height: AppSpacing.xxl),
                      ],
                    ),
                  ),
                ),
              ],
            ),
          };
        },
      ),
    );
  }
}

class _DetailShimmer extends StatelessWidget {
  const _DetailShimmer();

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.divider,
      highlightColor: AppColors.surface,
      child: Padding(
        padding: EdgeInsets.all(AppSpacing.md),
        child: Column(
          children: [
            Container(
              height: 180.h,
              width: double.infinity,
              color: AppColors.surface,
            ),
            SizedBox(height: AppSpacing.md),
            Container(height: 24.h, width: 180.w, color: AppColors.surface),
          ],
        ),
      ),
    );
  }
}
