import 'dart:io';

import 'package:click_and_fish/core/config/routes.dart';
import 'package:click_and_fish/core/cubits/deep_link_cubit.dart';
import 'package:click_and_fish/core/cubits/redirection_cubit.dart';
import 'package:click_and_fish/core/cubits/settings.dart';
import 'package:click_and_fish/core/cubits/settings_cubit.dart';
import 'package:click_and_fish/core/cubits/user_cubit.dart';
import 'package:click_and_fish/core/style/theme.dart';
import 'package:click_and_fish/core/utils/constants.dart';
import 'package:click_and_fish/core/utils/restart_app.dart';
import 'package:click_and_fish/core/widgets/bottom_navigation_bar_container.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flavor/flavor.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_i18n/flutter_i18n.dart';
// ignore: depend_on_referenced_packages
import 'package:flutter_localizations/flutter_localizations.dart';

//TODO: rollback mock
class App extends StatelessWidget {
  const App({super.key, this.home});

  @visibleForTesting
  final Widget? home;

  @override
  Widget build(BuildContext context) {
    return MultiBlocProvider(
      providers: [
        BlocProvider<UserCubit>(
          create: (BuildContext context) => getIt(),
        ),
        BlocProvider<SettingsCubit>(
          create: (BuildContext context) => getIt()..updateSettings(_retrieveDefaultSettings()),
        ),
        BlocProvider<DeepLinkCubit>(
          create: (BuildContext context) => getIt(),
        ),
        BlocProvider<RedirectionCubit>(
          create: (BuildContext context) => getIt(),
        ),
      ],
      child: BlocBuilder<SettingsCubit, Settings>(
        builder: (context, state) {
          final locale = state.locale;

          return FlavorBanner(
            child: MaterialApp(
              title: 'Click&Fish',
              debugShowCheckedModeBanner: false,
              theme: theme,
              locale: locale,
              localizationsDelegates: _retrieveLocalizationDelegates(context, locale),
              supportedLocales: supportedLocales,
              home: BlocListener<RedirectionCubit, RedirectionState>(
                listener: (context, state) {
                  if (state is RestartingApp) {
                    restartApp(context);
                  }
                },
                child: BlocListener<DeepLinkCubit, DeepLinkState>(
                  listener: (context, state) {
                    if (state is DeepLinkReceived) {}
                  },
                  // child: home ?? const SplashView(),
                  child: BottomNavigationBarContainer(),
                ),
              ),
              routes: routes,
            ),
          );
        },
      ),
    );
  }

  Settings _retrieveDefaultSettings() {
    final languageLocale = Platform.localeName.split('_').first;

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
