import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/features/profile/domain/entities/profile.dart';
import 'package:click_and_fish/features/profile/presentation/widgets/menu_list_tile.dart';
import 'package:flutter/material.dart';

class ProfileVerificationSection extends StatelessWidget {
  const ProfileVerificationSection({required this.profile, super.key});

  final Profile profile;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: CustomText(
            'profile.personal_information.verify_profile'.tr(context),
            type: TextType.h2,
          ),
        ),
        MenuListTile(
          callback: () {},
          text: 'profile.personal_information.verify_id'.tr(context),
          actionIconType: ActionIconType.add,
        ),
        MenuListTile(
          callback: () {},
          text: 'profile.personal_information.confirm_email'.tr(context),
          actionIconType: ActionIconType.add,
        ),
        MenuListTile(
          callback: () {},
          text: 'profile.personal_information.confirm_phone'.tr(context),
          actionIconType: ActionIconType.add,
        ),
      ],
    );
  }
}
