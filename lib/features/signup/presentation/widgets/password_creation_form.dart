import 'package:fish_mate/core/utils/extensions.dart';
import 'package:fish_mate/core/validators/equality_validator.dart';
import 'package:fish_mate/core/validators/password_validator.dart';
import 'package:fish_mate/core/widgets/password_input.dart';
import 'package:fish_mate/features/signup/presentation/bloc/password_creation_bloc.dart';
import 'package:flutter/material.dart';

class PasswordCreationForm extends StatelessWidget {
  const PasswordCreationForm({
    required this.state,
    required this.formKey,
    required this.passwordController,
    required this.passwordConfirmationController,
    super.key,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController passwordController;
  final TextEditingController passwordConfirmationController;
  final PasswordCreationState state;

  @override
  Widget build(BuildContext context) {
    final errorKey = state is PasswordCreationFailure ? (state as PasswordCreationFailure).error : null;
    final errorMessage = errorKey != null ? 'password_creation.error.$errorKey'.tr(context) : null;

    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PasswordInput(
            controller: passwordController,
            labelText: 'password_creation.password_placeholder'.tr(context),
            errorMessage: errorMessage,
            validator: (value) => passwordValidator(
              value,
              'password_creation.error.validator'.tr(context),
            ),
          ),
          const SizedBox(height: 28.0),
          PasswordInput(
            controller: passwordConfirmationController,
            labelText: 'password_creation.password_confirmation_placeholder'.tr(context),
            errorMessage: errorMessage,
            validator: (value) => equalityValidator(
              value,
              passwordController.text,
              'password_creation.error.unequal_password'.tr(context),
            ),
          ),
        ],
      ),
    );
  }
}
