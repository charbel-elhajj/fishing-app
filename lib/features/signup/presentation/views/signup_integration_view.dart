import 'package:click_and_fish/core/widgets/bottom_navigation_bar_container.dart';
import 'package:click_and_fish/core/widgets/loader.dart';
import 'package:click_and_fish/features/signup/presentation/bloc/signup_integration_bloc.dart';
import 'package:click_and_fish/features/signup/presentation/views/phone_number_view.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignupIntegrationView extends StatelessWidget {
  const SignupIntegrationView({super.key});
  static const routeName = '/connection/integration';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<SignupIntegrationBloc>()..add(PageLoaded()),
      child: Scaffold(
        body: BlocListener<SignupIntegrationBloc, SignupIntegrationState>(
          listener: (context, state) {
            if (state is SignupIntegrationUserRetrievalSuccess) {
              Navigator.of(context).pushReplacementNamed(BottomNavigationBarContainer.routeName);
            }
            if (state is SignupIntegrationUserRetrievalFailure) {
              Navigator.of(context).pushReplacementNamed(PhoneNumberView.routeName);
            }
          },
          child: const Center(child: Loader()),
        ),
      ),
    );
  }
}
