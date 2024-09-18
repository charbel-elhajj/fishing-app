import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/loader.dart';
import 'package:click_and_fish/features/signup/presentation/bloc/signup_method_selection_bloc.dart';
import 'package:click_and_fish/features/signup/presentation/views/signup_integration_view.dart';
import 'package:click_and_fish/features/signup/presentation/widgets/login_link.dart';
import 'package:click_and_fish/features/signup/presentation/widgets/signup_agreement.dart';
import 'package:click_and_fish/features/signup/presentation/widgets/signup_options_cta.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignupMethodSelectionView extends StatelessWidget {
  const SignupMethodSelectionView({super.key});

  static const routeName = '/signup/method-selection';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<SignupMethodSelectionBloc>(),
      child: Scaffold(
        appBar: AppBar(),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: BlocListener<SignupMethodSelectionBloc, SignupMethodSelectionState>(
            listener: (context, state) {
              if (state is EmailSelectionValid) {
                Navigator.of(context).pushNamed(SignupIntegrationView.routeName);
                BlocProvider.of<SignupMethodSelectionBloc>(context).add(TransitionStarted());
              }
            },
            child: BlocBuilder<SignupMethodSelectionBloc, SignupMethodSelectionState>(
              buildWhen: (previous, current) {
                if (previous is SignupMethodSelectionSubmittingChoice &&
                    current is SignupMethodSelectionSubmittingChoice) {
                  return false;
                }
                return previous != current;
              },
              builder: (context, state) {
                if (state is SignupMethodSelectionLoading) {
                  return Center(child: Loader());
                }
                return Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      'signup_method_selection.title'.tr(context),
                      type: TextType.h1,
                    ),
                    const SignupOptionsCta(),
                    const LoginLink(),
                    const SignupAgreement(),
                    Container(),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
