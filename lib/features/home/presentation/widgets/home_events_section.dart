import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/utils/date_formatters.dart';
import '../../../../core/widgets/network_image_view.dart';
import '../../../matches/presentation/pages/event_detail_page.dart';
import '../../domain/entities/club_event.dart';

class HomeEventsSection extends StatelessWidget {
  const HomeEventsSection({super.key, required this.events});

  final List<ClubEvent> events;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      height: 220.h,
      child: ListView.separated(
        scrollDirection: Axis.horizontal,
        padding: EdgeInsetsDirectional.symmetric(horizontal: AppSpacing.md),
        itemCount: events.length,
        separatorBuilder: (context, index) => SizedBox(width: AppSpacing.sm),
        itemBuilder: (context, index) {
          final ClubEvent event = events[index];
          return InkWell(
            onTap: () => EventDetailPage.open(context, event.id),
            borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
            child: Container(
              width: 240.w,
              decoration: BoxDecoration(
                color: AppColors.surface,
                borderRadius: BorderRadius.circular(AppSpacing.radiusLg),
                boxShadow: [
                  BoxShadow(
                    color: AppColors.shadow,
                    blurRadius: AppSpacing.cardElevationBlur,
                    offset: Offset(0, 4.h),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  NetworkImageView(
                    url: event.imageUrl,
                    width: 240.w,
                    height: 110.h,
                    borderRadius: BorderRadius.vertical(
                      top: Radius.circular(AppSpacing.radiusLg),
                    ),
                  ),
                  Padding(
                    padding: EdgeInsets.all(AppSpacing.sm),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (event.publishedAt != null)
                          Text(
                            DateFormatters.gregorianShort(event.publishedAt!),
                            style: Theme.of(context).textTheme.bodySmall,
                          ),
                        SizedBox(height: AppSpacing.xxs),
                        Text(
                          event.title,
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                          style: Theme.of(context).textTheme.titleMedium,
                        ),
                      ],
                    ),
                  ),
                ],
              ),
            ),
          );
        },
      ),
    );
  }
}
