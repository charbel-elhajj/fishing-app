import 'package:fish_mate/core/utils/extensions.dart';
import 'package:fish_mate/features/signup/presentation/bloc/email_signup_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EmailSignupCta extends StatelessWidget {
  const EmailSignupCta({
    required this.formKey,
    required this.emailController,
    super.key,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: () {
          BlocProvider.of<EmailSignupBloc>(context).add(
            EmailSignupSubmitted(
              formKey,
              emailController.text,
            ),
          );
        },
        child: Text('email_signup.cta'.tr(context)),
      ),
    );
  }
}
