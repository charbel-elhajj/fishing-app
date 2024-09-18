import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/features/login/presentation/bloc/login_method_selection_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LoginOptionsCta extends StatelessWidget {
  const LoginOptionsCta({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SizedBox(
          width: double.infinity,
          child: ElevatedButton(
            onPressed: () => BlocProvider.of<LoginMethodSelectionBloc>(context).add(EmailLoginButtonPressed()),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Icon(Icons.email_outlined, color: Theme.of(context).primaryColor),
                const SizedBox(width: 10),
                Text('login_method_selection.by_email'.tr(context)),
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
              foregroundColor: MaterialStateProperty.all(googleForegroundColor),
            ),
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                Image.asset('assets/images/png/google-logo.png', height: 20.0),
                const SizedBox(width: 10),
                Text('login_method_selection.with_google'.tr(context)),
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
                Text('login_method_selection.with_facebook'.tr(context)),
              ],
            ),
          ),
        ),
      ],
    );
  }
}
