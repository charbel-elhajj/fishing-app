import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/features/login/presentation/bloc/reset_password_validation_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ResetPasswordValidationCta extends StatelessWidget {
  const ResetPasswordValidationCta({
    required this.formKey,
    required this.passwordController,
    required this.passwordconfirmationController,
    super.key,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController passwordController;
  final TextEditingController passwordconfirmationController;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: () {
          BlocProvider.of<ResetPasswordValidationBloc>(context).add(
            ResetPasswordValidationRequested(
              formKey,
              passwordController.text,
              passwordconfirmationController.text,
            ),
          );
        },
        child: Text('reset_password_validation.cta'.tr(context)),
      ),
    );
  }
}
