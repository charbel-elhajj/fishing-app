import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/features/signup/presentation/views/signup_integration_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:flutter_svg/svg.dart';
import 'package:click_and_fish/features/country_selection/presentation/views/country_selection_view.dart';
import 'package:click_and_fish/features/splash/presentation/bloc/splash_bloc.dart';
import 'package:click_and_fish/injection_manager.dart';

class SplashView extends StatelessWidget {
  const SplashView({super.key});

  static const routeName = '/splash';

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final logoWidth = screenWidth * 4 / 5;

    return BlocProvider(
      create: (context) => getIt<SplashBloc>()..add(const SplashStarted()),
      child: Scaffold(
        body: BlocListener<SplashBloc, SplashState>(
          listener: (context, state) {
            if (state is TokenRetrievalFailure) {
              Navigator.pushReplacementNamed(context, CountrySelectionView.routeName);
            }
            if (state is TokenRetrievalSuccess) {
              Navigator.pushReplacementNamed(context, SignupIntegrationView.routeName);
            }
          },
          child: Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                SvgPicture.asset(
                  'assets/images/svg/logo-txt.svg',
                  width: logoWidth,
                  theme: SvgTheme(currentColor: primaryColor),
                  colorFilter: ColorFilter.mode(primaryColor, BlendMode.srcIn),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
