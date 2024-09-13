import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/validators/equality_validator.dart';
import 'package:click_and_fish/core/validators/password_validator.dart';
import 'package:click_and_fish/core/widgets/password_input.dart';
import 'package:click_and_fish/features/login/presentation/bloc/reset_password_validation_bloc.dart';
import 'package:flutter/material.dart';

class ResetPasswordValidationForm extends StatelessWidget {
  const ResetPasswordValidationForm({
    required this.state,
    required this.formKey,
    required this.passwordController,
    required this.passwordConfirmationController,
    super.key,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController passwordController;
  final TextEditingController passwordConfirmationController;
  final ResetPasswordValidationState state;

  @override
  Widget build(BuildContext context) {
    final errorKey = state is ResetPasswordValidationFailure ? (state as ResetPasswordValidationFailure).error : null;
    final errorMessage = errorKey != null ? 'reset_password_validation.error.$errorKey'.tr(context) : null;

    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PasswordInput(
            controller: passwordController,
            labelText: 'reset_password_validation.password_placeholder'.tr(context),
            errorMessage: errorMessage,
            validator: (value) => passwordValidator(
              value,
              'reset_password_validation.error.validator'.tr(context),
            ),
          ),
          const SizedBox(height: 28.0),
          PasswordInput(
            controller: passwordConfirmationController,
            labelText: 'reset_password_validation.password_confirmation_placeholder'.tr(context),
            errorMessage: errorMessage,
            validator: (value) => equalityValidator(
              value,
              passwordController.text,
              'reset_password_validation.error.unequal_password'.tr(context),
            ),
          ),
        ],
      ),
    );
  }
}
