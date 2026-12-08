import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:flutter_widget_from_html_core/flutter_widget_from_html_core.dart';
import 'package:share_plus/share_plus.dart';
import 'package:shimmer/shimmer.dart';
import 'package:url_launcher/url_launcher.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/di/injection.dart';
import '../../../../core/localization/generated/app_localizations.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/date_formatters.dart';
import '../../../../core/widgets/network_image_view.dart';
import '../cubit/news_detail_cubit.dart';

class NewsDetailPage extends StatelessWidget {
  const NewsDetailPage({super.key, required this.postId});

  final int postId;

  static Future<void> open(BuildContext context, int postId) {
    return Navigator.of(context).push(
      MaterialPageRoute<void>(builder: (_) => NewsDetailPage(postId: postId)),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => NewsDetailCubit(sl())..load(postId),
      child: _NewsDetailView(postId: postId),
    );
  }
}

class _NewsDetailView extends StatelessWidget {
  const _NewsDetailView({required this.postId});

  final int postId;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    return Scaffold(
      body: BlocBuilder<NewsDetailCubit, NewsDetailState>(
        builder: (context, state) {
          return switch (state) {
            NewsDetailInitial() || NewsDetailLoading() => CustomScrollView(
              slivers: [
                SliverAppBar(pinned: true, title: Text(l10n.news)),
                const SliverFillRemaining(child: _DetailShimmer()),
              ],
            ),
            NewsDetailError(:final message) => Center(
              child: Padding(
                padding: EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(message, textAlign: TextAlign.center),
                    SizedBox(height: AppSpacing.md),
                    FilledButton(
                      onPressed: () =>
                          context.read<NewsDetailCubit>().load(postId),
                      child: Text(l10n.retry),
                    ),
                  ],
                ),
              ),
            ),
            NewsDetailSuccess(:final post) => CustomScrollView(
              slivers: [
                SliverAppBar(
                  pinned: true,
                  expandedHeight: 240.h,
                  backgroundColor: AppColors.primary,
                  actions: [
                    IconButton(
                      tooltip: l10n.share,
                      onPressed: () {
                        SharePlus.instance.share(
                          ShareParams(
                            text: '${post.title}\n${post.link}',
                            subject: post.title,
                          ),
                        );
                      },
                      icon: const Icon(Icons.share_outlined),
                    ),
                  ],
                  flexibleSpace: FlexibleSpaceBar(
                    background: NetworkImageView(url: post.imageUrl),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.all(AppSpacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (post.primaryCategory != null) ...[
                          Text(
                            post.primaryCategory!,
                            style: Theme.of(context).textTheme.labelLarge
                                ?.copyWith(color: AppColors.primary),
                          ),
                          SizedBox(height: AppSpacing.xs),
                        ],
                        Text(
                          post.title,
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        if (post.publishedAt != null) ...[
                          SizedBox(height: AppSpacing.xs),
                          Text(
                            DateFormatters.gregorian(post.publishedAt!),
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        ],
                        SizedBox(height: AppSpacing.md),
                        HtmlWidget(
                          post.contentHtml.isEmpty
                              ? '<p>${post.excerpt}</p>'
                              : post.contentHtml,
                          textStyle: Theme.of(context).textTheme.bodyLarge,
                          onTapUrl: (url) async {
                            final uri = Uri.tryParse(url);
                            if (uri == null) return false;
                            return launchUrl(
                              uri,
                              mode: LaunchMode.externalApplication,
                            );
                          },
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
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Container(height: 28.h, width: 220.w, color: AppColors.surface),
            SizedBox(height: AppSpacing.sm),
            Container(height: 14.h, width: 120.w, color: AppColors.surface),
            SizedBox(height: AppSpacing.md),
            Container(
              height: 14.h,
              width: double.infinity,
              color: AppColors.surface,
            ),
            SizedBox(height: AppSpacing.xs),
            Container(
              height: 14.h,
              width: double.infinity,
              color: AppColors.surface,
            ),
            SizedBox(height: AppSpacing.xs),
            Container(height: 14.h, width: 180.w, color: AppColors.surface),
          ],
        ),
      ),
    );
  }
}
