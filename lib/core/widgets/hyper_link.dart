import 'package:click_and_fish/core/style/text_style.dart';
import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';

class HyperLink extends StatelessWidget {
  const HyperLink(
    this.text, {
    super.key,
    this.callback,
  });

  final String text;
  final void Function()? callback;

  @override
  Widget build(BuildContext context) {
    return RichText(
      text: TextSpan(
        text: text,
        style: linkStyle,
        recognizer: TapGestureRecognizer()..onTap = callback ?? () {},
      ),
    );
  }
}
