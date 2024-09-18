import 'package:click_and_fish/core/style/text_style.dart';
import 'package:click_and_fish/core/utils/launch_url.dart';
import 'package:click_and_fish/core/widgets/custom_checkbox.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class LinkedCheckbox extends StatelessWidget {
  const LinkedCheckbox({
    required this.text,
    required this.linkText,
    required this.url,
    super.key,
    this.onChanged,
    this.isError,
  });

  final void Function(bool)? onChanged;
  final String text;
  final String linkText;
  final String url;
  final bool? isError;

  @override
  Widget build(BuildContext context) {
    return CustomCheckbox(
      child: RichText(
        text: TextSpan(
          children: [
            TextSpan(
              text: text,
              style: bodyStyle,
            ),
            TextSpan(
              text: linkText,
              style: linkStyle,
              recognizer: TapGestureRecognizer()..onTap = () => launchUrl(url),
            ),
          ],
        ),
      ),
      isError: isError,
      onChanged: onChanged,
    );
  }
}
