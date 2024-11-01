import 'package:click_and_fish/core/widgets/number_selector.dart';
import 'package:flutter/material.dart';

class NumberSelectorDialog extends StatelessWidget {
  const NumberSelectorDialog({
    required this.callback,
    required this.title,
    required this.ctaText,
    this.max,
    this.min = 0,
    super.key,
  });

  final void Function(int value) callback;
  final String title;
  final String ctaText;
  final int? max;
  final int min;

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: NumberSelector(
        callback: (value) {
          callback(value);
          Navigator.of(context).pop();
        },
        title: title,
        ctaText: ctaText,
        min: min,
        max: max,
      ),
    );
  }
}
