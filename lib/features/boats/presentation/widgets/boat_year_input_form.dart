import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/validators/year_validator.dart';
import 'package:flutter/material.dart';

class BoatYearInputForm extends StatelessWidget {
  const BoatYearInputForm({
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
              labelText: 'YYYY',
            ),
            controller: controller,
            keyboardType: TextInputType.number,
            validator: (value) => yearValidator(value, 'boat_year_input.error.invalid'.tr(context)),
            maxLength: 4,
          ),
        ],
      ),
    );
  }
}
