import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/validators/mandatory_field_validator.dart';
import 'package:flutter/material.dart';

class BrandInputForm extends StatelessWidget {
  const BrandInputForm({
    required this.formKey,
    required this.controller,
    super.key,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          TextFormField(
            decoration: InputDecoration(
              labelText: 'boat_brand_input.label'.tr(context),
            ),
            controller: controller,
            keyboardType: TextInputType.name,
            textCapitalization: TextCapitalization.words,
            validator: (value) => mandatoryFieldValidator(value, 'boat_brand_input.error.mandatory'.tr(context)),
            maxLength: 30,
          ),
        ],
      ),
    );
  }
}
