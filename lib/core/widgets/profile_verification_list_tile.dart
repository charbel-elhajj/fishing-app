import 'package:enum_to_string/enum_to_string.dart';
import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class ProfileVerificationListTile extends StatelessWidget {
  const ProfileVerificationListTile({required this.isVerified, required this.type, super.key});

  final bool isVerified;
  final VerificationTypes type;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        icon,
        SizedBox(
          width: 16.0,
        ),
        CustomText('verification_list_tile.$translationKey'.tr(context)),
      ],
    );
  }

  String get translationKey => EnumToString.convertToString(type);

  Widget get icon => isVerified
      ? Icon(
          Icons.check_circle_outline,
          color: primaryColor,
        )
      : Icon(
          Icons.cancel,
          color: errorColor,
        );
}

enum VerificationTypes { email, phone, id }
