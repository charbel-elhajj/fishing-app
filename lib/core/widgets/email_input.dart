import 'package:click_and_fish/core/utils/types.dart';
import 'package:flutter/material.dart';

class EmailInput extends StatelessWidget {
  const EmailInput({
    required this.labelText,
    required this.controller,
    super.key,
    this.errorMessage,
    this.validator,
  });

  final String labelText;
  final String? errorMessage;
  final TextEditingController controller;
  final Validator validator;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        labelText: labelText,
        errorText: errorMessage,
      ),
      controller: controller,
      keyboardType: TextInputType.emailAddress,
      validator: validator,
    );
  }
}
