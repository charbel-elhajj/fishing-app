import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/validators/measure_validator.dart';
import 'package:flutter/material.dart';

class BoatLengthInputForm extends StatelessWidget {
  const BoatLengthInputForm({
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
              labelText: 'boat_length_input.label'.tr(context),
            ),
            controller: controller,
            keyboardType: TextInputType.number,
            validator: (value) => measureValidator(value, 'boat_length_input.error.invalid'.tr(context)),
          ),
        ],
      ),
    );
  }
}
