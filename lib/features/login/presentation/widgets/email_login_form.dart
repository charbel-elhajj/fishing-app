import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/validators/email_validator.dart';
import 'package:click_and_fish/core/validators/mandatory_field_validator.dart';
import 'package:click_and_fish/core/widgets/email_input.dart';
import 'package:click_and_fish/core/widgets/password_input.dart';
import 'package:click_and_fish/features/login/presentation/bloc/email_login_bloc.dart';
import 'package:click_and_fish/features/login/presentation/widgets/forgot_password_link.dart';
import 'package:flutter/material.dart';

class EmailLoginForm extends StatelessWidget {
  const EmailLoginForm({
    required this.state,
    required this.formKey,
    required this.emailController,
    required this.passwordController,
    super.key,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;
  final TextEditingController passwordController;
  final EmailLoginState state;

  @override
  Widget build(BuildContext context) {
    final errorKey = state is EmailLoginFailure ? (state as EmailLoginFailure).error : null;
    final errorMessage = errorKey != null ? 'email_login.error.$errorKey'.tr(context) : null;

    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          EmailInput(
            controller: emailController,
            labelText: 'email_login.email_placeholder'.tr(context),
            errorMessage: errorMessage,
            validator: (value) => emailValidator(value, 'email_login.error.validator'.tr(context)),
          ),
          const SizedBox(height: 28.0),
          PasswordInput(
            controller: passwordController,
            errorMessage: errorMessage,
            labelText: 'email_login.password_placeholder'.tr(context),
            validator: (value) => mandatoryFieldValidator(value, 'email_login.error.password'.tr(context)),
          ),
          const SizedBox(height: 28.0),
          const ForgotPasswordLink(),
        ],
      ),
    );
  }
}
