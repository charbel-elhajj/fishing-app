import 'package:fish_mate/core/utils/extensions.dart';
import 'package:fish_mate/core/validators/email_validator.dart';
import 'package:fish_mate/core/validators/mandatory_field_validator.dart';
import 'package:fish_mate/features/login/presentation/bloc/email_login_bloc.dart';
import 'package:fish_mate/features/login/presentation/widgets/forgot_password_link.dart';
import 'package:flutter/material.dart';

class EmailLoginForm extends StatelessWidget {
  const EmailLoginForm({
    super.key,
    required this.state,
    required this.formKey,
    required this.emailController,
    required this.passwordController,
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
          TextFormField(
            decoration: InputDecoration(
              labelText: 'email_login.email_placeholder'.tr(context),
              errorText: errorMessage,
            ),
            controller: emailController,
            keyboardType: TextInputType.emailAddress,
            validator: (value) => emailValidator(value, 'email_login.error.validator'.tr(context)),
          ),
          const SizedBox(height: 28.0),
          TextFormField(
            decoration: InputDecoration(
              labelText: 'email_login.password_placeholder'.tr(context),
              errorText: errorMessage,
            ),
            controller: passwordController,
            obscureText: true,
            validator: (value) => mandatoryFieldValidator(value, 'email_login.error.password'.tr(context)),
          ),
          const SizedBox(height: 28.0),
          const ForgotPasswordLink(),
        ],
      ),
    );
  }
}
