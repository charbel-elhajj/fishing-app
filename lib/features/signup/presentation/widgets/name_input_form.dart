import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/validators/mandatory_field_validator.dart';
import 'package:click_and_fish/features/signup/presentation/bloc/name_input_bloc.dart';
import 'package:flutter/material.dart';

class NameInputForm extends StatelessWidget {
  const NameInputForm({
    required this.state,
    required this.formKey,
    required this.firstNameController,
    required this.lastNameController,
    super.key,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController firstNameController;
  final TextEditingController lastNameController;
  final NameInputState state;

  @override
  Widget build(BuildContext context) {
    final errorKey = state is NameInputFailure ? (state as NameInputFailure).error : null;
    final errorMessage = errorKey != null ? 'name_input.error.$errorKey'.tr(context) : null;

    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextFormField(
            decoration: InputDecoration(
              labelText: 'name_input.first_name_placeholder'.tr(context),
              errorText: errorMessage,
            ),
            controller: firstNameController,
            keyboardType: TextInputType.name,
            textCapitalization: TextCapitalization.words,
            validator: (value) => mandatoryFieldValidator(value, 'name_input.error.mandatory'.tr(context)),
          ),
          const SizedBox(height: 28.0),
          TextFormField(
            decoration: InputDecoration(
              labelText: 'name_input.last_name_placeholder'.tr(context),
              errorText: errorMessage,
            ),
            controller: lastNameController,
            keyboardType: TextInputType.name,
            textCapitalization: TextCapitalization.words,
            validator: (value) => mandatoryFieldValidator(value, 'name_input.error.mandatory'.tr(context)),
          ),
        ],
      ),
    );
  }
}
