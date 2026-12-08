import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:shimmer/shimmer.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../cubit/news_cubit.dart';
import '../widgets/news_card.dart';
import '../widgets/news_category_chips.dart';
import '../widgets/news_search_field.dart';
import 'news_detail_page.dart';

class NewsPage extends StatelessWidget {
  const NewsPage({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => NewsCubit(sl())..load(),
      child: const _NewsView(),
    );
  }
}

class _NewsView extends StatelessWidget {
  const _NewsView();

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    return Scaffold(
      body: BlocBuilder<NewsCubit, NewsState>(
        builder: (context, state) {
          return switch (state) {
            NewsInitial() || NewsLoading() => const _NewsLoading(),
            NewsError(:final message) => Center(
              child: Padding(
                padding: EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(message, textAlign: TextAlign.center),
                    SizedBox(height: AppSpacing.md),
                    FilledButton(
                      onPressed: () => context.read<NewsCubit>().load(),
                      child: Text(l10n.retry),
                    ),
                  ],
                ),
              ),
            ),
            NewsSuccess(
              :final posts,
              :final categories,
              :final selectedCategoryId,
              :final searchQuery,
            ) =>
              RefreshIndicator(
                color: AppColors.primary,
                onRefresh: () => context.read<NewsCubit>().refresh(),
                child: CustomScrollView(
                  physics: const AlwaysScrollableScrollPhysics(),
                  slivers: [
                    SliverToBoxAdapter(
                      child: NewsSearchField(
                        hint: l10n.searchNews,
                        initialQuery: searchQuery,
                        onChanged: context.read<NewsCubit>().search,
                      ),
                    ),
                    if (categories.isNotEmpty)
                      SliverToBoxAdapter(
                        child: NewsCategoryChips(
                          categories: categories,
                          selectedCategoryId: selectedCategoryId,
                          allLabel: l10n.allCategories,
                          onSelected: context.read<NewsCubit>().selectCategory,
                        ),
                      ),
                    SliverPadding(
                      padding: EdgeInsetsDirectional.fromSTEB(
                        AppSpacing.md,
                        AppSpacing.md,
                        AppSpacing.md,
                        AppSpacing.xxl,
                      ),
                      sliver: posts.isEmpty
                          ? SliverToBoxAdapter(
                              child: Padding(
                                padding: EdgeInsets.only(top: 48.h),
                                child: Center(child: Text(l10n.emptyNews)),
                              ),
                            )
                          : SliverList.separated(
                              itemCount: posts.length,
                              separatorBuilder: (context, index) =>
                                  SizedBox(height: AppSpacing.md),
                              itemBuilder: (context, index) {
                                final post = posts[index];
                                return NewsCard(
                                  post: post,
                                  onTap: () =>
                                      NewsDetailPage.open(context, post.id),
                                );
                              },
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

class _NewsLoading extends StatelessWidget {
  const _NewsLoading();

  @override
  Widget build(BuildContext context) {
    return Shimmer.fromColors(
      baseColor: AppColors.divider,
      highlightColor: AppColors.surface,
      child: ListView.separated(
        padding: EdgeInsets.all(AppSpacing.md),
        itemCount: 4,
        separatorBuilder: (context, index) => SizedBox(height: AppSpacing.md),
        itemBuilder: (context, index) {
          return Container(
            height: 240.h,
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
