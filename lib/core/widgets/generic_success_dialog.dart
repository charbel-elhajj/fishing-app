import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class GenericSuccessDialog extends StatelessWidget {
  const GenericSuccessDialog({
    required this.bodyText,
    required this.ctaText,
    required this.dismissCallback,
    super.key,
  });

  final String bodyText;
  final String ctaText;
  final void Function() dismissCallback;

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      icon: Icon(
        Icons.check_circle,
        color: secondaryColor,
        size: 32,
      ),
      contentPadding: const EdgeInsets.all(16.0),
      content: CustomText(bodyText, textAlign: TextAlign.center),
      actionsPadding: const EdgeInsets.all(16.0),
      actions: [TextButton(onPressed: dismissCallback, child: CustomText(ctaText))],
    );
  }
}
