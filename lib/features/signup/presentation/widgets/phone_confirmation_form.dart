import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/validators/length_validator.dart';
import 'package:click_and_fish/core/widgets/confirmation_code_input.dart';
import 'package:click_and_fish/features/signup/presentation/bloc/phone_confirmation_bloc.dart';
import 'package:flutter/material.dart';

class PhoneConfirmationForm extends StatelessWidget {
  const PhoneConfirmationForm({
    required this.state,
    required this.formKey,
    required this.codeController,
    super.key,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController codeController;
  final PhoneConfirmationState state;
  final maxLength = 6;

  @override
  Widget build(BuildContext context) {
    final errorKey = state is PhoneConfirmationFailure ? (state as PhoneConfirmationFailure).error : null;
    final errorMessage = errorKey != null ? 'phone_confirmation.error.$errorKey'.tr(context) : null;

    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          ConfirmationCodeInput(
            controller: codeController,
            labelText: 'phone_confirmation.code_placeholder'.tr(context),
            errorMessage: errorMessage,
            validator: (value) => lengthValidator(
              value,
              maxLength,
              'phone_confirmation.error.validator'.tr(context),
            ),
            maxLength: maxLength,
          ),
        ],
      ),
    );
  }
}
