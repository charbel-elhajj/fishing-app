import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/features/signup/presentation/bloc/signup_method_selection_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignupOptionsCta extends StatelessWidget {
  const SignupOptionsCta({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () => BlocProvider.of<SignupMethodSelectionBloc>(context).add(EmailSignupButtonPressed()),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.email_outlined, color: Theme.of(context).primaryColor),
                const SizedBox(width: 10),
                Text('signup_method_selection.by_email'.tr(context)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () => BlocProvider.of<SignupMethodSelectionBloc>(context).add(GoogleSignupButtonPressed()),
            style: ButtonStyle(
              foregroundColor: MaterialStateProperty.all(googleForegroundColor),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset('assets/images/png/google-logo.png', height: 20.0),
                const SizedBox(width: 10),
                Text('signup_method_selection.with_google'.tr(context)),
              ],
            ),
          ),
        ),
        const SizedBox(height: 10),
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () {},
            style: ButtonStyle(
              backgroundColor: MaterialStateProperty.all(facebookColor),
              foregroundColor: MaterialStateProperty.all(Theme.of(context).colorScheme.inversePrimary),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset('assets/images/png/facebook-logo.png', height: 20.0),
                const SizedBox(width: 10),
                Text('signup_method_selection.with_facebook'.tr(context)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
