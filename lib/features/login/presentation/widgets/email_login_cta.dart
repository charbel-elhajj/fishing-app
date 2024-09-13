import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/features/login/presentation/bloc/email_login_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EmailLoginCta extends StatelessWidget {
  const EmailLoginCta({
    required this.formKey,
    required this.emailController,
    required this.passwordController,
    super.key,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;
  final TextEditingController passwordController;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: () {
          BlocProvider.of<EmailLoginBloc>(context).add(
            EmailLoginRequested(
              formKey,
              emailController.text,
              passwordController.text,
            ),
          );
        },
        child: Text('email_login.cta'.tr(context)),
      ),
    );
  }
}
