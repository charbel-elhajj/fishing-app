import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class SelectionListTile extends StatelessWidget {
  const SelectionListTile({
    required this.title,
    required this.onTap,
    super.key,
  });

  final String title;
  final void Function() onTap;
  @override
  Widget build(BuildContext context) {
    return ListTile(
      contentPadding: EdgeInsets.all(0),
      title: CustomText(title),
      trailing: Icon(
        Icons.keyboard_arrow_right,
        color: primaryColor,
        size: 32,
      ),
      onTap: onTap,
    );
  }
}
