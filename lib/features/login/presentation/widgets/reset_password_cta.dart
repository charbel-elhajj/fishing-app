import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/features/login/presentation/bloc/reset_password_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ResetPasswordCta extends StatelessWidget {
  const ResetPasswordCta({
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
          BlocProvider.of<ResetPasswordBloc>(context).add(
            ResetPasswordRequested(
              formKey,
              emailController.text,
            ),
          );
        },
        child: Text('reset_password.cta'.tr(context)),
      ),
    );
  }
}
