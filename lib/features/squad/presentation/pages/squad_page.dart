import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../cubit/squad_cubit.dart';
import '../widgets/member_card.dart';
import '../widgets/member_group_chips.dart';
import '../widgets/member_search_field.dart';
import 'member_detail_page.dart';

class SquadPage extends StatelessWidget {
  const SquadPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => SquadCubit(sl())..load(),
      child: const _SquadView(),
    );
  }
}

class _SquadView extends StatelessWidget {
  const _SquadView();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    return Scaffold(
      body: BlocBuilder<SquadCubit, SquadState>(
        builder: (context, state) {
          return switch (state) {
            SquadInitial() || SquadLoading() => const _SquadLoading(),
            SquadError(:final message) => Center(
              child: Padding(
                padding: EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(message, textAlign: TextAlign.center),
                    SizedBox(height: AppSpacing.md),
                    FilledButton(
                      onPressed: () => context.read<SquadCubit>().load(),
                      child: Text(l10n.retry),
                    ),
                  ],
                ),
              ),
            ),
            SquadSuccess(
              :final members,
              :final groups,
              :final selectedGroupId,
              :final searchQuery,
            ) =>
              RefreshIndicator(
                color: AppColors.primary,
                onRefresh: () => context.read<SquadCubit>().refresh(),
                child: CustomScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  slivers: [
                    SliverToBoxAdapter(
                      child: MemberSearchField(
                        hint: l10n.searchMembers,
                        initialQuery: searchQuery,
                        onChanged: context.read<SquadCubit>().search,
                      ),
                    ),
                    if (groups.isNotEmpty)
                      SliverToBoxAdapter(
                        child: MemberGroupChips(
                          groups: groups,
                          selectedGroupId: selectedGroupId,
                          allLabel: l10n.allMemberships,
                          onSelected: context.read<SquadCubit>().selectGroup,
                        ),
                      ),
                    if (members.isEmpty)
                      SliverToBoxAdapter(
                        child: Padding(
                          padding: EdgeInsets.only(top: 48.h),
                          child: Center(child: Text(l10n.emptyMembers)),
                        ),
                      )
                    else
                      SliverPadding(
                        padding: EdgeInsetsDirectional.fromSTEB(
                          AppSpacing.md,
                          AppSpacing.md,
                          AppSpacing.md,
                          AppSpacing.xxl,
                        ),
                        sliver: SliverGrid(
                          gridDelegate:
                              SliverGridDelegateWithFixedCrossAxisCount(
                                crossAxisCount: 2,
                                mainAxisSpacing: AppSpacing.md,
                                crossAxisSpacing: AppSpacing.md,
                                childAspectRatio: 0.78,
                              ),
                          delegate: SliverChildBuilderDelegate((
                            context,
                            index,
                          ) {
                            final member = members[index];
                            return MemberCard(
                              member: member,
                              onTap: () =>
                                  MemberDetailPage.open(context, member.id),
                            );
                          }, childCount: members.length),
                        ),
                      ),
                  ],
                ),
              ),
          };
        },
      ),
    );
  }
}

class _SquadLoading extends StatelessWidget {
  const _SquadLoading();

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.divider,
      highlightColor: AppColors.surface,
      child: GridView.builder(
        padding: EdgeInsets.all(AppSpacing.md),
        itemCount: 6,
        gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          mainAxisSpacing: AppSpacing.md,
          crossAxisSpacing: AppSpacing.md,
          childAspectRatio: 0.78,
        ),
        itemBuilder: (context, index) {
          return Container(
            decoration: BoxDecoration(
              color: AppColors.surface,
              borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            ),
          );
        },
      ),
    );
  }
}
