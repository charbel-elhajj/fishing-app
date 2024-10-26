import 'package:click_and_fish/core/style/text_style.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class HyperLink extends StatelessWidget {
  const HyperLink(
    this.text, {
    super.key,
    this.callback,
    this.isBold = false,
  });

  final String text;
  final bool isBold;
  final void Function()? callback;

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        text: text,
        style: linkStyle.copyWith(fontWeight: isBold ? FontWeight.bold : null),
        recognizer: TapGestureRecognizer()..onTap = callback ?? () {},
      ),
    );
  }
}
