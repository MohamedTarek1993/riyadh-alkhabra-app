import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/date_formatters.dart';
import '../../../../core/widgets/network_image_view.dart';
import '../../../news/domain/entities/news_post.dart';
import '../../../news/presentation/pages/news_detail_page.dart';

class HomeNewsSlider extends StatefulWidget {
  const HomeNewsSlider({super.key, required this.posts});

  final List<NewsPost> posts;

  @override
  State<HomeNewsSlider> createState() => _HomeNewsSliderState();
}

class _HomeNewsSliderState extends State<HomeNewsSlider> {
  int _index = 0;

  @override
  Widget build(BuildContext context) {
    if (widget.posts.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      children: [
        SizedBox(
          height: 210.h,
          child: PageView.builder(
            itemCount: widget.posts.length,
            onPageChanged: (value) => setState(() => _index = value),
            itemBuilder: (context, index) {
              final NewsPost post = widget.posts[index];
              return Padding(
                padding: EdgeInsetsDirectional.symmetric(
                  horizontal: AppSpacing.md,
                ),
                child: _NewsHeroCard(post: post),
              );
            },
          ),
        ),
        SizedBox(height: AppSpacing.sm),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(widget.posts.length, (i) {
            final bool active = i == _index;
            return AnimatedContainer(
              duration: const Duration(milliseconds: 200),
              margin: EdgeInsetsDirectional.symmetric(horizontal: 3.w),
              width: active ? 18.w : 7.w,
              height: 7.h,
              decoration: BoxDecoration(
                color: active ? AppColors.primary : AppColors.divider,
                borderRadius: BorderRadius.circular(20.r),
              ),
            );
          }),
        ),
      ],
    );
  }
}

class _NewsHeroCard extends StatelessWidget {
  const _NewsHeroCard({required this.post});

  final NewsPost post;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Colors.transparent,
      child: InkWell(
        onTap: () => NewsDetailPage.open(context, post.id),
        borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
        child: Ink(
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            boxShadow: [
              BoxShadow(
                color: AppColors.shadow,
                blurRadius: AppSpacing.cardElevationBlur,
                offset: Offset(0, 4.h),
              ),
            ],
          ),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            child: Stack(
              fit: StackFit.expand,
              children: [
                NetworkImageView(url: post.imageUrl),
                DecoratedBox(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        Colors.transparent,
                        AppColors.primary.withValues(alpha: 0.9),
                      ],
                    ),
                  ),
                ),
                Padding(
                  padding: EdgeInsets.all(AppSpacing.md),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.end,
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      if (post.publishedAt != null)
                        Text(
                          DateFormatters.gregorianShort(post.publishedAt!),
                          style: Theme.of(context).textTheme.bodySmall
                              ?.copyWith(color: AppColors.accentOnDark),
                        ),
                      SizedBox(height: AppSpacing.xxs),
                      Text(
                        post.title,
                        maxLines: 2,
                        overflow: TextOverflow.ellipsis,
                        style: Theme.of(context).textTheme.titleMedium
                            ?.copyWith(color: AppColors.textOnPrimary),
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
