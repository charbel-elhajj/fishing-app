import 'package:fish_mate/core/utils/extensions.dart';
import 'package:fish_mate/core/validators/email_validator.dart';
import 'package:fish_mate/core/widgets/email_input.dart';
import 'package:fish_mate/features/login/presentation/bloc/reset_password_bloc.dart';
import 'package:flutter/material.dart';

class ResetPasswordForm extends StatelessWidget {
  const ResetPasswordForm({
    required this.state,
    required this.formKey,
    required this.emailController,
    super.key,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;
  final ResetPasswordState state;

  @override
  Widget build(BuildContext context) {
    final errorKey = state is ResetPasswordFailure ? (state as ResetPasswordFailure).error : null;
    final errorMessage = errorKey != null ? 'reset_password.error.$errorKey'.tr(context) : null;

    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          EmailInput(
            controller: emailController,
            labelText: 'reset_password.email_placeholder'.tr(context),
            errorMessage: errorMessage,
            validator: (value) => emailValidator(value, 'reset_password.error.validator'.tr(context)),
          ),
        ],
      ),
    );
  }
}
