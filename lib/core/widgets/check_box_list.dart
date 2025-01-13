import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class CheckBoxList<T> extends StatelessWidget {
  const CheckBoxList({
    required this.elements,
    required this.selectedElements,
    required this.displayElement,
    required this.onValueChanged,
    super.key,
  });

  final List<T> elements;
  final List<T> selectedElements;
  final String Function(T element) displayElement;
  final void Function(T element, bool value) onValueChanged;

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemCount: elements.length,
      itemBuilder: (context, i) {
        return CheckboxListTile(
          controlAffinity: ListTileControlAffinity.trailing,
          value: selectedElements.contains(elements[i]),
          title: CustomText(displayElement(elements[i])),
          onChanged: (value) => onValueChanged(elements[i], value ?? false),
        );
      },
    );
  }
}
