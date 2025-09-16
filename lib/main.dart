import 'package:flutter/material.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:my_flutter_website/routes/app_route.dart';
import 'package:my_flutter_website/shared/app_locale_controller.dart';
import 'package:my_flutter_website/shared/app_theme_controller.dart';
import 'package:my_flutter_website/style/app_theme.dart';
import 'l10n/app_localizations.dart';

import 'features/home/presentation/home_page.dart';

void main() {
  runApp(ProviderScope(child: const MyApp()));
}

class MyApp extends ConsumerWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final locale = ref.watch(appLocaleControllerProvider);
    final theme = ref.watch(appThemeControllerProvider);

    return MaterialApp.router(
      localizationsDelegates: const [
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      darkTheme: AppTheme(fontFamily: _fontFamily(locale.value)).dart,
      theme: AppTheme(fontFamily: _fontFamily(locale.value)).light,
      themeMode: theme.value,
      supportedLocales: const [
        Locale('en'), // English
        Locale('ko'), // 한국어
      ],
      locale: Locale(locale.value ?? 'en'),
      routerConfig: AppRoute.router,
    );
  }

  String _fontFamily(String? locale) {
    return (locale ?? 'en') == 'en' ? 'NotoSans' : 'Pretendard';
  }
}
