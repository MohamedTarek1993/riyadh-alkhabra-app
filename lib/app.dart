import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import 'core/constants/app_keys.dart';
import 'core/localization/generated/app_localizations.dart';
import 'core/routing/main_shell.dart';
import 'core/theme/app_theme.dart';
import 'core/widgets/app_splash.dart';

class AlJawaaApp extends StatelessWidget {
  const AlJawaaApp({super.key});

  static const Size _designSize = Size(390, 844);

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: _designSize,
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp(
          key: const ValueKey(AppKeys.mainShell),
          debugShowCheckedModeBanner: false,
          title: 'رياض الخبراء',
          theme: AppTheme.light(),
          darkTheme: AppTheme.dark(),
          themeMode: ThemeMode.light,
          locale: const Locale('ar'),
          supportedLocales: AppLocalizations.supportedLocales,
          localizationsDelegates: const [
            AppLocalizations.delegate,
            GlobalMaterialLocalizations.delegate,
            GlobalWidgetsLocalizations.delegate,
            GlobalCupertinoLocalizations.delegate,
          ],
          builder: (context, appChild) {
            return Directionality(
              textDirection: TextDirection.rtl,
              child: appChild ?? const SizedBox.shrink(),
            );
          },
          home: child,
        );
      },
      child: const AppSplash(child: MainShell()),
    );
  }
}
