import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/validators/length_validator.dart';
import 'package:click_and_fish/core/widgets/confirmation_code_input.dart';
import 'package:click_and_fish/features/login/presentation/bloc/reset_password_confirmation_bloc.dart';
import 'package:flutter/material.dart';

class ResetPasswordConfirmationForm extends StatelessWidget {
  const ResetPasswordConfirmationForm({
    required this.state,
    required this.formKey,
    required this.codeController,
    super.key,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController codeController;
  final ResetPasswordConfirmationState state;
  final maxLength = 6;

  @override
  Widget build(BuildContext context) {
    final errorKey =
        state is ResetPasswordConfirmationFailure ? (state as ResetPasswordConfirmationFailure).error : null;
    final errorMessage = errorKey != null ? 'reset_password_confirmation.error.$errorKey'.tr(context) : null;

    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ConfirmationCodeInput(
            controller: codeController,
            labelText: 'reset_password_confirmation.code_placeholder'.tr(context),
            errorMessage: errorMessage,
            validator: (value) => lengthValidator(
              value,
              maxLength,
              'reset_password_confirmation.error.validator'.tr(context),
            ),
            maxLength: maxLength,
          ),
        ],
      ),
    );
  }
}
