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
import '../cubit/event_detail_cubit.dart';

class EventDetailPage extends StatelessWidget {
  const EventDetailPage({super.key, required this.eventId});

  final int eventId;

  static Future<void> open(BuildContext context, int eventId) {
    return Navigator.of(context).push(
      MaterialPageRoute<void>(
        builder: (_) => EventDetailPage(eventId: eventId),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => EventDetailCubit(sl())..load(eventId),
      child: _EventDetailView(eventId: eventId),
    );
  }
}

class _EventDetailView extends StatelessWidget {
  const _EventDetailView({required this.eventId});

  final int eventId;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    return Scaffold(
      body: BlocBuilder<EventDetailCubit, EventDetailState>(
        builder: (context, state) {
          return switch (state) {
            EventDetailInitial() || EventDetailLoading() => CustomScrollView(
              slivers: [
                SliverAppBar(pinned: true, title: Text(l10n.matches)),
                const SliverFillRemaining(child: _DetailShimmer()),
              ],
            ),
            EventDetailError(:final message) => Center(
              child: Padding(
                padding: EdgeInsets.all(AppSpacing.lg),
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Text(message, textAlign: TextAlign.center),
                    SizedBox(height: AppSpacing.md),
                    FilledButton(
                      onPressed: () =>
                          context.read<EventDetailCubit>().load(eventId),
                      child: Text(l10n.retry),
                    ),
                  ],
                ),
              ),
            ),
            EventDetailSuccess(:final event) => CustomScrollView(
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
                            text: '${event.title}\n${event.link}',
                            subject: event.title,
                          ),
                        );
                      },
                      icon: const Icon(Icons.share_outlined),
                    ),
                  ],
                  flexibleSpace: FlexibleSpaceBar(
                    background: NetworkImageView(url: event.imageUrl),
                  ),
                ),
                SliverToBoxAdapter(
                  child: Padding(
                    padding: EdgeInsets.all(AppSpacing.md),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        if (event.isPast) ...[
                          Text(
                            l10n.eventEnded,
                            style: Theme.of(context).textTheme.labelLarge
                                ?.copyWith(color: AppColors.primary),
                          ),
                          SizedBox(height: AppSpacing.xs),
                        ],
                        Text(
                          event.title,
                          style: Theme.of(context).textTheme.headlineMedium,
                        ),
                        SizedBox(height: AppSpacing.md),
                        _MetaRow(
                          icon: Icons.event_outlined,
                          label: l10n.eventDate,
                          value: event.displayDate == null
                              ? '-'
                              : DateFormatters.isoDate(event.displayDate!),
                        ),
                        if (event.eventTime != null) ...[
                          SizedBox(height: AppSpacing.sm),
                          _MetaRow(
                            icon: Icons.schedule,
                            label: l10n.eventTime,
                            value: event.eventTime!,
                          ),
                        ],
                        if (event.venue != null && event.venue!.isNotEmpty) ...[
                          SizedBox(height: AppSpacing.sm),
                          _MetaRow(
                            icon: Icons.location_on_outlined,
                            label: l10n.eventVenue,
                            value: event.venue!,
                          ),
                        ],
                        SizedBox(height: AppSpacing.md),
                        HtmlWidget(
                          event.contentHtml.isEmpty
                              ? '<p>${event.description}</p>'
                              : event.contentHtml,
                          textStyle: Theme.of(context).textTheme.bodyLarge,
                          onTapUrl: (url) async {
                            final uri = Uri.tryParse(url);
                            if (uri == null) {
                              return false;
                            }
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

class _MetaRow extends StatelessWidget {
  const _MetaRow({
    required this.icon,
    required this.label,
    required this.value,
  });

  final IconData icon;
  final String label;
  final String value;

  @override
  Widget build(BuildContext context) {
    return Row(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Icon(icon, color: AppColors.primary, size: 20.r),
        SizedBox(width: AppSpacing.sm),
        Expanded(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                label,
                style: Theme.of(
                  context,
                ).textTheme.bodySmall?.copyWith(fontWeight: FontWeight.w700),
              ),
              Text(value, style: Theme.of(context).textTheme.bodyLarge),
            ],
          ),
        ),
      ],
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
          ],
        ),
      ),
    );
  }
}
