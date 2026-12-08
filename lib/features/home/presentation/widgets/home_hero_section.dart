import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../core/constants/api_endpoints.dart';
import '../../../../core/constants/app_spacing.dart';
import '../../../../core/theme/app_colors.dart';
import '../../../../core/widgets/network_image_view.dart';

class HomeHeroSlide {
  const HomeHeroSlide({
    required this.imageUrl,
    required this.badge,
    required this.title,
    required this.body,
  });

  final String imageUrl;
  final String badge;
  final String title;
  final String body;
}

class HomeHeroSection extends StatefulWidget {
  const HomeHeroSection({
    super.key,
    required this.slides,
    required this.yearsLabel,
    required this.clientsLabel,
    this.primaryActionLabel,
    this.secondaryActionLabel,
    this.onPrimaryAction,
    this.onSecondaryAction,
  });

  final List<HomeHeroSlide> slides;
  final String yearsLabel;
  final String clientsLabel;
  final String? primaryActionLabel;
  final String? secondaryActionLabel;
  final VoidCallback? onPrimaryAction;
  final VoidCallback? onSecondaryAction;

  @override
  State<HomeHeroSection> createState() => _HomeHeroSectionState();
}

class _HomeHeroSectionState extends State<HomeHeroSection> {
  final PageController _controller = PageController();
  int _index = 0;
  Timer? _timer;

  @override
  void initState() {
    super.initState();
    _startAutoPlay();
  }

  @override
  void didUpdateWidget(covariant HomeHeroSection oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.slides.length != widget.slides.length) {
      _startAutoPlay();
    }
  }

  void _startAutoPlay() {
    _timer?.cancel();
    if (widget.slides.length < 2) {
      return;
    }
    _timer = Timer.periodic(const Duration(seconds: 5), (_) {
      if (!mounted || !_controller.hasClients) {
        return;
      }
      final int next = (_index + 1) % widget.slides.length;
      _controller.animateToPage(
        next,
        duration: const Duration(milliseconds: 450),
        curve: Curves.easeInOut,
      );
    });
  }

  @override
  void dispose() {
    _timer?.cancel();
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final List<HomeHeroSlide> slides = widget.slides.isEmpty
        ? const [
            HomeHeroSlide(
              imageUrl: ApiEndpoints.homeHeroImageUrl,
              badge: '',
              title: '',
              body: '',
            ),
          ]
        : widget.slides;

    return Column(
      children: [
        SizedBox(
          height: 320.h,
          width: double.infinity,
          child: Stack(
            children: [
              PageView.builder(
                controller: _controller,
                itemCount: slides.length,
                onPageChanged: (value) => setState(() => _index = value),
                itemBuilder: (context, index) {
                  return _HeroSlideView(
                    slide: slides[index],
                    primaryActionLabel: widget.primaryActionLabel,
                    secondaryActionLabel: widget.secondaryActionLabel,
                    onPrimaryAction: widget.onPrimaryAction,
                    onSecondaryAction: widget.onSecondaryAction,
                    yearsLabel: widget.yearsLabel,
                    clientsLabel: widget.clientsLabel,
                  );
                },
              ),
              if (slides.length > 1)
                Positioned(
                  bottom: AppSpacing.md,
                  left: 0,
                  right: 0,
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: List.generate(slides.length, (i) {
                      final bool active = i == _index;
                      return AnimatedContainer(
                        duration: const Duration(milliseconds: 200),
                        margin: EdgeInsetsDirectional.symmetric(
                          horizontal: 3.w,
                        ),
                        width: active ? 18.w : 7.w,
                        height: 7.h,
                        decoration: BoxDecoration(
                          color: active
                              ? AppColors.membershipGoldAccent
                              : AppColors.surface.withValues(alpha: 0.45),
                          borderRadius: BorderRadius.circular(20.r),
                        ),
                      );
                    }),
                  ),
                ),
            ],
          ),
        ),
      ],
    );
  }
}

class _HeroSlideView extends StatelessWidget {
  const _HeroSlideView({
    required this.slide,
    required this.yearsLabel,
    required this.clientsLabel,
    this.primaryActionLabel,
    this.secondaryActionLabel,
    this.onPrimaryAction,
    this.onSecondaryAction,
  });

  final HomeHeroSlide slide;
  final String yearsLabel;
  final String clientsLabel;
  final String? primaryActionLabel;
  final String? secondaryActionLabel;
  final VoidCallback? onPrimaryAction;
  final VoidCallback? onSecondaryAction;

  @override
  Widget build(BuildContext context) {
    return Stack(
      fit: StackFit.expand,
      children: [
        NetworkImageView(
          url: slide.imageUrl,
          width: double.infinity,
          height: 320.h,
        ),
        DecoratedBox(
          decoration: BoxDecoration(
            gradient: LinearGradient(
              begin: Alignment.topCenter,
              end: Alignment.bottomCenter,
              colors: [
                AppColors.primaryDark.withValues(alpha: 0.35),
                AppColors.primaryDark.withValues(alpha: 0.82),
              ],
            ),
          ),
        ),
        Padding(
          padding: EdgeInsets.fromLTRB(
            AppSpacing.lg,
            AppSpacing.md,
            AppSpacing.lg,
            AppSpacing.xl,
          ),
          child: FittedBox(
            fit: BoxFit.scaleDown,
            child: SizedBox(
              width: MediaQuery.sizeOf(context).width - (AppSpacing.lg * 2),
              child: Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  if (slide.badge.isNotEmpty)
                    Container(
                      padding: EdgeInsetsDirectional.symmetric(
                        horizontal: AppSpacing.sm,
                        vertical: AppSpacing.xxs,
                      ),
                      decoration: BoxDecoration(
                        color: AppColors.surface.withValues(alpha: 0.16),
                        borderRadius: BorderRadius.circular(
                          AppSpacing.radiusXl,
                        ),
                        border: Border.all(
                          color: AppColors.membershipGoldAccent.withValues(
                            alpha: 0.7,
                          ),
                        ),
                      ),
                      child: Text(
                        slide.badge,
                        style: Theme.of(context).textTheme.labelLarge?.copyWith(
                          color: AppColors.membershipGoldAccent,
                        ),
                      ),
                    ),
                  SizedBox(height: AppSpacing.md),
                  Text(
                    slide.title,
                    textAlign: TextAlign.center,
                    style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                      color: AppColors.textOnPrimary,
                      fontSize: 26.sp,
                      height: 1.3,
                    ),
                  ),
                  SizedBox(height: AppSpacing.sm),
                  Text(
                    slide.body,
                    textAlign: TextAlign.center,
                    maxLines: 4,
                    overflow: TextOverflow.ellipsis,
                    style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                      color: AppColors.textOnPrimary.withValues(alpha: 0.9),
                      height: 1.55,
                    ),
                  ),
                  SizedBox(height: AppSpacing.lg),
                  Row(
                    children: [
                      Expanded(child: _StatChip(label: yearsLabel)),
                      SizedBox(width: AppSpacing.sm),
                      Expanded(child: _StatChip(label: clientsLabel)),
                    ],
                  ),
                  if (primaryActionLabel != null ||
                      secondaryActionLabel != null) ...[
                    SizedBox(height: AppSpacing.md),
                    Row(
                      children: [
                        if (primaryActionLabel != null)
                          Expanded(
                            child: FilledButton(
                              onPressed: onPrimaryAction,
                              style: FilledButton.styleFrom(
                                backgroundColor: AppColors.membershipGoldAccent,
                                foregroundColor: AppColors.secondary,
                              ),
                              child: Text(primaryActionLabel!),
                            ),
                          ),
                        if (primaryActionLabel != null &&
                            secondaryActionLabel != null)
                          SizedBox(width: AppSpacing.sm),
                        if (secondaryActionLabel != null)
                          Expanded(
                            child: OutlinedButton(
                              onPressed: onSecondaryAction,
                              style: OutlinedButton.styleFrom(
                                foregroundColor: AppColors.textOnPrimary,
                                side: BorderSide(
                                  color: AppColors.surface.withValues(
                                    alpha: 0.55,
                                  ),
                                ),
                              ),
                              child: Text(secondaryActionLabel!),
                            ),
                          ),
                      ],
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}

class _StatChip extends StatelessWidget {
  const _StatChip({required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.all(AppSpacing.sm),
      decoration: BoxDecoration(
        color: AppColors.surface.withValues(alpha: 0.12),
        borderRadius: BorderRadius.circular(AppSpacing.radiusMd),
        border: Border.all(
          color: AppColors.accentOnDark.withValues(alpha: 0.35),
        ),
      ),
      child: Text(
        label,
        textAlign: TextAlign.center,
        style: Theme.of(context).textTheme.bodySmall?.copyWith(
          color: AppColors.accentOnDark,
          fontWeight: FontWeight.w700,
        ),
      ),
    );
  }
}
