import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/validators/mandatory_field_validator.dart';
import 'package:flutter/material.dart';

class IdentityVerificationForm extends StatelessWidget {
  const IdentityVerificationForm({
    required this.formKey,
    required this.firstNameController,
    required this.lastNameController,
    super.key,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController firstNameController;
  final TextEditingController lastNameController;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextFormField(
            decoration: InputDecoration(
              labelText: 'id_verification_name.first_name_placeholder'.tr(context),
            ),
            controller: firstNameController,
            keyboardType: TextInputType.name,
            textCapitalization: TextCapitalization.words,
            validator: (value) => mandatoryFieldValidator(value, 'id_verification_name.error.mandatory'.tr(context)),
            maxLength: 50,
            buildCounter: (context, {required currentLength, required isFocused, required maxLength}) => null,
          ),
          const SizedBox(height: 28.0),
          TextFormField(
            decoration: InputDecoration(
              labelText: 'id_verification_name.last_name_placeholder'.tr(context),
            ),
            controller: lastNameController,
            keyboardType: TextInputType.name,
            textCapitalization: TextCapitalization.words,
            validator: (value) => mandatoryFieldValidator(value, 'id_verification_name.error.mandatory'.tr(context)),
            maxLength: 100,
            buildCounter: (context, {required currentLength, required isFocused, required maxLength}) => null,
          ),
        ],
      ),
    );
  }
}
