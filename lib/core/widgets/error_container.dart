import 'package:flutter/material.dart';
import 'package:fish_mate/core/widgets/custom_text.dart';

class ErrorContainer extends StatelessWidget {
  const ErrorContainer({
    super.key,
    required this.errorMessage,
  });

  final String errorMessage;

  @override
  Widget build(BuildContext context) {
    return CustomText(
      errorMessage,
      type: TextType.h4,
      copyWith: TextStyle(
        color: Theme.of(context).colorScheme.error,
      ),
    );
  }
}
