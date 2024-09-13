import 'package:flutter/material.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';

class ErrorContainer extends StatelessWidget {
  const ErrorContainer({
    required this.errorMessage,
    super.key,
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
