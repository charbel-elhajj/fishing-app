import 'dart:io';

import 'package:fish_mate/core/config/routes.dart';
import 'package:fish_mate/core/cubits/settings.dart';
import 'package:fish_mate/core/cubits/settings_cubit.dart';
import 'package:fish_mate/core/cubits/user_cubit.dart';
import 'package:fish_mate/core/style/theme.dart';
import 'package:fish_mate/core/utils/constants.dart';
import 'package:fish_mate/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_i18n/flutter_i18n.dart';
// ignore: depend_on_referenced_packages
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:fish_mate/features/spalsh/presentation/views/splash_view.dart';

class App extends StatelessWidget {
  const App({super.key, this.home});

  @visibleForTesting
  final Widget? home;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<UserCubit>(
          create: (BuildContext context) => getIt<UserCubit>(),
        ),
        BlocProvider<SettingsCubit>(
          create: (BuildContext context) => getIt<SettingsCubit>()..updateSettings(_retrieveDefaultSettings()),
        ),
      ],
      child: BlocBuilder<SettingsCubit, Settings>(
        builder: (context, state) {
          final locale = state.locale;

          return MaterialApp(
            title: 'Fish Mate',
            debugShowCheckedModeBanner: false,
            theme: theme,
            locale: locale,
            localizationsDelegates: _retrieveLocalizationDelegates(context, locale),
            supportedLocales: supportedLocales,
            home: home ?? const SplashView(),
            routes: routes,
          );
        },
      ),
    );
  }

  Settings _retrieveDefaultSettings() {
    final languageLocale = Platform.localeName.split('_').first;
    print('current language $languageLocale');

    return Settings(language: languageLocale, country: defaultCountryCode);
  }

  List<LocalizationsDelegate> _retrieveLocalizationDelegates(BuildContext context, Locale locale) {
    final customLocalizationDelegate = FlutterI18nDelegate(
      translationLoader: FileTranslationLoader(
        basePath: 'assets/translations',
        forcedLocale: locale,
      ),
    );

    return [
      customLocalizationDelegate,
      GlobalMaterialLocalizations.delegate,
      GlobalCupertinoLocalizations.delegate,
      GlobalWidgetsLocalizations.delegate
    ];
  }
}
