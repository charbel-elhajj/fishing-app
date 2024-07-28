import 'package:fish_mate/core/utils/extensions.dart';
import 'package:fish_mate/core/validators/length_validator.dart';
import 'package:fish_mate/core/widgets/confirmation_code_input.dart';
import 'package:fish_mate/features/signup/presentation/bloc/email_confirmation_bloc.dart';
import 'package:flutter/material.dart';

class EmailConfirmationForm extends StatelessWidget {
  const EmailConfirmationForm({
    required this.state,
    required this.formKey,
    required this.codeController,
    super.key,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController codeController;
  final EmailConfirmationState state;
  final maxLength = 6;

  @override
  Widget build(BuildContext context) {
    final errorKey = state is EmailConfirmationFailure ? (state as EmailConfirmationFailure).error : null;
    final errorMessage = errorKey != null ? 'email_confirmation.error.$errorKey'.tr(context) : null;

    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ConfirmationCodeInput(
            controller: codeController,
            labelText: 'email_confirmation.code_placeholder'.tr(context),
            errorMessage: errorMessage,
            validator: (value) => lengthValidator(
              value,
              maxLength,
              'email_confirmation.error.validator'.tr(context),
            ),
            maxLength: maxLength,
          ),
        ],
      ),
    );
  }
}
