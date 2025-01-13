import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class CustomSelector<T> extends StatelessWidget {
  const CustomSelector({
    required this.onSelection,
    required this.display,
    required this.items,
    this.subtitleDisplay,
    super.key,
  });

  final void Function(T value) onSelection;
  final String Function(T value) display;
  final String Function(T value)? subtitleDisplay;
  final List<T> items;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemBuilder: _buildItems,
      itemCount: items.length,
      separatorBuilder: (_, __) => const Divider(
        color: lightGreyColor,
      ),
    );
  }

  Widget? _buildItems(BuildContext context, int index) {
    final item = items[index];
    final displayText = display(item);
    final subtitleText = subtitleDisplay?.call(item);

    return ListTile(
      title: CustomText(
        displayText,
        type: TextType.h4,
        copyWith: TextStyle(color: primaryColor, fontWeight: FontWeight.bold),
      ),
      subtitle: subtitleText != null ? CustomText(subtitleText) : null,
      trailing: Icon(
        Icons.keyboard_arrow_right,
        color: primaryColor,
        size: 32,
      ),
      onTap: () => onSelection(item),
    );
  }
}
