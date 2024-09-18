import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/features/login/presentation/bloc/login_method_selection_bloc.dart';
import 'package:click_and_fish/features/login/presentation/widgets/login_options_cta.dart';
import 'package:click_and_fish/features/login/presentation/widgets/signup_link.dart';
import 'package:click_and_fish/features/signup/presentation/views/signup_integration_view.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginMethodSelectionView extends StatelessWidget {
  const LoginMethodSelectionView({super.key});

  static const routeName = '/login/method-selection';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<LoginMethodSelectionBloc>(),
      child: Scaffold(
        appBar: AppBar(),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: BlocListener<LoginMethodSelectionBloc, LoginMethodSelectionState>(
            listener: (context, state) {
              if (state is EmailSelectionValid) {
                Navigator.of(context).pushNamed(SignupIntegrationView.routeName);
              }
            },
            child: Column(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                CustomText(
                  'login_method_selection.title'.tr(context),
                  type: TextType.h1,
                ),
                const LoginOptionsCta(),
                const SignupLink(),
                Container(),
                Container(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}
