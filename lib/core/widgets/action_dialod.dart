import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class ActionDialod extends StatelessWidget {
  const ActionDialod({
    required this.title,
    required this.mainCta,
    required this.mainCallback,
    this.icon,
    this.secondaryCta,
    this.secondaryCallback,
    super.key,
  });

  final Widget? icon;
  final String title;
  final String mainCta;
  final String? secondaryCta;
  final void Function() mainCallback;
  final void Function()? secondaryCallback;

  @override
  Widget build(BuildContext context) {
    return Container(
      child: AlertDialog(
        icon: icon,
        contentPadding: const EdgeInsets.all(16.0),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            CustomText(
              title,
              textAlign: TextAlign.center,
              type: TextType.h1,
            ),
            const SizedBox(height: 16.0),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(onPressed: mainCallback, child: Text(mainCta)),
            ),
            const SizedBox(height: 16.0),
            if (secondaryCta != null)
              SizedBox(
                width: double.infinity,
                child: TextButton(onPressed: secondaryCallback, child: Text(secondaryCta!)),
              ),
            const SizedBox(height: 16.0),
          ],
        ),
      ),
    );
  }
}
