import 'package:click_and_fish/core/utils/types.dart';
import 'package:flutter/material.dart';

class ConfirmationCodeInput extends StatelessWidget {
  const ConfirmationCodeInput({
    required this.labelText,
    required this.controller,
    required this.maxLength,
    super.key,
    this.errorMessage,
    this.validator,
  });

  final String labelText;
  final String? errorMessage;
  final TextEditingController controller;
  final Validator validator;
  final int maxLength;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        labelText: labelText,
        errorText: errorMessage,
      ),
      controller: controller,
      keyboardType: TextInputType.number,
      validator: validator,
      maxLength: maxLength,
    );
  }
}
