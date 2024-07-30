import 'package:flutter/material.dart';

class CustomCheckbox extends StatefulWidget {
  const CustomCheckbox({
    required this.child,
    super.key,
    this.onChanged,
    this.isError,
  });
  final void Function(bool)? onChanged;
  final Widget child;
  final bool? isError;

  @override
  State<CustomCheckbox> createState() => _CustomCheckboxState();
}

class _CustomCheckboxState extends State<CustomCheckbox> {
  bool currentValue = false;

  @override
  Widget build(BuildContext context) {
    return CheckboxListTile(
      controlAffinity: ListTileControlAffinity.leading,
      value: currentValue,
      title: widget.child,
      isError: widget.isError ?? false,
      onChanged: (value) {
        setState(() => currentValue = value ?? false);
        widget.onChanged?.call(value ?? false);
      },
    );
  }
}
