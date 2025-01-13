import 'package:enum_to_string/enum_to_string.dart';
import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/style/text_style.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:flutter/material.dart';

class SafetyItemsListTile extends StatelessWidget {
  const SafetyItemsListTile({
    required this.type,
    this.infoCallback,
    super.key,
    this.imageKeyOverride,
  });

  final Enum type;
  final void Function()? infoCallback;
  final String? imageKeyOverride;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(top: 32.0),
      child: Row(
        children: [
          Image.asset(
            'assets/images/png/${imageKeyOverride ?? translationKey}.png',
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
                  if (infoCallback != null)
                    WidgetSpan(
                      child: Icon(Icons.info_outline_rounded, size: 16),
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
