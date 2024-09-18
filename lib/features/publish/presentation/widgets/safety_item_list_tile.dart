import 'package:enum_to_string/enum_to_string.dart';
import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/style/text_style.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class SafetyItemsListTile extends StatelessWidget {
  const SafetyItemsListTile({required this.type, super.key});

  final SafetyItemType type;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 32.0),
      child: Row(
        children: [
          Image.asset(
            'assets/images/png/$translationKey.png',
            width: 36.0,
          ),
          SizedBox(
            width: 12.0,
          ),
          Expanded(
            child: RichText(
              text: TextSpan(
                children: [
                  TextSpan(
                    text: 'publish_info.$translationKey.title'.tr(context),
                    style: headline3Style.copyWith(fontWeight: FontWeight.bold, color: primaryColor),
                  ),
                  TextSpan(
                    text: 'publish_info.$translationKey.body'.tr(context),
                    style: bodyStyle,
                  ),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  String get translationKey => EnumToString.convertToString(type);
}

enum SafetyItemType { jacket, kit, extinguisher, communication }
