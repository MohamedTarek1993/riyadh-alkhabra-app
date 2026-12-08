import 'package:audioplayers/audioplayers.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../constants/app_spacing.dart';
import '../localization/generated/app_localizations.dart';
import '../theme/app_colors.dart';
import 'club_logo.dart';

class AppSplash extends StatefulWidget {
  const AppSplash({super.key, required this.child});

  final Widget child;

  @override
  State<AppSplash> createState() => _AppSplashState();
}

class _AppSplashState extends State<AppSplash>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller;
  late final Animation<double> _logoScale;
  late final Animation<double> _ring;
  AudioPlayer? _player;
  bool _showSplash = true;
  bool _splashVisible = true;

  @override
  void initState() {
    super.initState();
    _controller = AnimationController(
      vsync: this,
      duration: const Duration(milliseconds: 1400),
    )..forward();
    _logoScale = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0, 0.7, curve: Curves.easeOutBack),
    );
    _ring = CurvedAnimation(
      parent: _controller,
      curve: const Interval(0.15, 1, curve: Curves.easeOut),
    );
    _start();
  }

  Future<void> _start() async {
    try {
      final AudioPlayer player = AudioPlayer();
      _player = player;
      await player.setReleaseMode(ReleaseMode.stop);
      await player.play(AssetSource('audio/whistle.wav'));
    } catch (_) {
      _player = null;
    }
    await Future<void>.delayed(const Duration(milliseconds: 2300));
    if (!mounted) {
      return;
    }
    setState(() => _splashVisible = false);
    await Future<void>.delayed(const Duration(milliseconds: 420));
    if (mounted) {
      setState(() => _showSplash = false);
    }
  }

  @override
  void dispose() {
    _controller.dispose();
    _player?.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return Stack(
      children: [
        widget.child,
        if (_showSplash)
          Positioned.fill(
            child: IgnorePointer(
              child: AnimatedOpacity(
                opacity: _splashVisible ? 1 : 0,
                duration: const Duration(milliseconds: 380),
                child: DecoratedBox(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [AppColors.primary, AppColors.primaryDark],
                    ),
                  ),
                  child: _SplashMark(logoScale: _logoScale, ring: _ring),
                ),
              ),
            ),
          ),
      ],
    );
  }
}

class _SplashMark extends StatelessWidget {
  const _SplashMark({required this.logoScale, required this.ring});

  final Animation<double> logoScale;
  final Animation<double> ring;

  @override
  Widget build(BuildContext context) {
    final AppLocalizations l10n = AppLocalizations.of(context);

    return ColoredBox(
      color: Colors.transparent,
      child: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            AnimatedBuilder(
              animation: ring,
              builder: (context, child) {
                return Container(
                  width: 168.r,
                  height: 168.r,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    shape: BoxShape.circle,
                    border: Border.all(
                      color: AppColors.accentOnDark.withValues(
                        alpha: 0.25 + (0.55 * ring.value),
                      ),
                      width: 2 + (4 * (1 - ring.value)),
                    ),
                  ),
                  child: ScaleTransition(scale: logoScale, child: child),
                );
              },
              child: const ClubLogo(size: 108, onPrimary: true),
            ),
            SizedBox(height: AppSpacing.lg),
            Text(
              l10n.appName,
              style: Theme.of(context).textTheme.headlineMedium?.copyWith(
                color: AppColors.textOnPrimary,
                fontWeight: FontWeight.w800,
                fontSize: 28.sp,
              ),
            ),
            SizedBox(height: AppSpacing.xs),
            Text(
              l10n.splashTagline,
              textAlign: TextAlign.center,
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(
                color: AppColors.accentOnDark,
              ),
            ),
          ],
        ),
      ),
    );
  }
}
