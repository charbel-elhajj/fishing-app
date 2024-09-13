import 'package:click_and_fish/core/utils/types.dart';
import 'package:flutter/material.dart';

class PasswordInput extends StatefulWidget {
  const PasswordInput({
    required this.labelText,
    required this.controller,
    this.errorMessage,
    super.key,
    this.validator,
  });

  final String labelText;
  final String? errorMessage;
  final TextEditingController controller;
  final Validator validator;

  @override
  State<PasswordInput> createState() => _PasswordInputState();
}

class _PasswordInputState extends State<PasswordInput> {
  bool _obscureText = true;

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      decoration: InputDecoration(
        labelText: widget.labelText,
        errorText: widget.errorMessage,
        suffixIcon: IconButton(
          icon: Icon(
            _obscureText ? Icons.visibility : Icons.visibility_off,
          ),
          onPressed: () {
            setState(() {
              _obscureText = !_obscureText;
            });
          },
        ),
      ),
      controller: widget.controller,
      obscureText: _obscureText,
      validator: widget.validator,
    );
  }
}
