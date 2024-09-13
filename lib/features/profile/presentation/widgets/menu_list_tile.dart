import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class MenuListTile extends StatelessWidget {
  const MenuListTile({
    required this.text,
    required this.callback,
    this.actionIconType,
    this.hasArrow = true,
    this.isDanger = false,
    super.key,
  });

  final void Function() callback;
  final ActionIconType? actionIconType;
  final String text;
  final bool hasArrow;
  final bool isDanger;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.symmetric(horizontal: 0, vertical: 0),
      leading: icon,
      title: CustomText(
        text,
        copyWith: TextStyle(color: color, fontWeight: FontWeight.bold),
      ),
      trailing: hasArrow
          ? Icon(
              Icons.arrow_forward_ios,
              color: color,
            )
          : null,
      onTap: callback,
    );
  }

  Widget? get icon => switch (actionIconType) {
        null => null,
        ActionIconType.add => Icon(Icons.add_circle_outline, color: color),
        ActionIconType.edit => Icon(Icons.edit, color: color),
      };

  Color get color => isDanger ? errorColor : primaryColor;
}

enum ActionIconType { add, edit }
