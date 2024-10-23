import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:flutter/widgets.dart';

class InformationListTile extends StatelessWidget {
  const InformationListTile({
    required this.text,
    required this.icon,
    super.key,
  });

  final String text;
  final Widget icon;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        icon,
        SizedBox(width: 16.0),
        CustomText(
          text,
          copyWith: TextStyle(color: primaryColor, fontWeight: FontWeight.bold),
        ),
      ],
    );
  }
}
