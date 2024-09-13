import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/features/profile/domain/entities/profile.dart';
import 'package:click_and_fish/features/profile/presentation/widgets/menu_list_tile.dart';
import 'package:flutter/material.dart';

class AboutSection extends StatelessWidget {
  const AboutSection({required this.profile, super.key});

  final Profile profile;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: CustomText(
            'profile.personal_information.about_you'.tr(context),
            type: TextType.h2,
          ),
        ),
        MenuListTile(
          callback: () {},
          text: 'profile.personal_information.${hasDescription ? 'add_bio' : 'update_bio'}'.tr(context),
          actionIconType: hasDescription ? ActionIconType.add : ActionIconType.edit,
        ),
        MenuListTile(
          callback: () {},
          text: 'profile.personal_information.choose_preferences'.tr(context),
          actionIconType: ActionIconType.add,
        ),
      ],
    );
  }

  bool get hasDescription => profile.description.isNotEmpty;
}
