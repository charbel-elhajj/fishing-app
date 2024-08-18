import 'package:fish_mate/core/style/colors.dart';
import 'package:fish_mate/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class MenuListTile extends StatelessWidget {
  const MenuListTile({
    required this.text,
    required this.callback,
    this.actionIconType,
    this.hasArrow = true,
    super.key,
  });

  final void Function() callback;
  final ActionIconType? actionIconType;
  final String text;
  final bool hasArrow;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 0, vertical: 0),
      leading: icon,
      title: CustomText(
        text,
        copyWith: TextStyle(color: primaryColor, fontWeight: FontWeight.bold),
      ),
      trailing: hasArrow
          ? Icon(
              Icons.arrow_forward_ios,
              color: primaryColor,
            )
          : null,
      onTap: callback,
    );
  }

  Widget? get icon => switch (actionIconType) {
        null => null,
        ActionIconType.add => Icon(Icons.add_circle_outline, color: primaryColor),
        ActionIconType.edit => Icon(Icons.edit, color: primaryColor),
      };
}

enum ActionIconType { add, edit }
