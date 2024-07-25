import 'package:fish_mate/core/config/routes.dart';
import 'package:fish_mate/core/cubits/user_cubit.dart';
import 'package:fish_mate/core/style/theme.dart';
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
        BlocProvider<UserCubit>(create: (BuildContext context) => getIt<UserCubit>()),
      ],
      child: MaterialApp(
        title: 'Fish Mate',
        debugShowCheckedModeBanner: false,
        theme: theme,
        locale: const Locale('en'),
        localizationsDelegates: _retrieveLocalizationDelegates(context),
        supportedLocales: const [Locale('en')],
        home: home ?? const SplashView(),
        routes: routes,
      ),
    );
  }

  List<LocalizationsDelegate> _retrieveLocalizationDelegates(BuildContext context) {
    final customLocalizationDelegate = FlutterI18nDelegate(
      translationLoader: FileTranslationLoader(
        basePath: 'assets/translations',
        forcedLocale: const Locale('en'),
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
