import 'package:fish_mate/core/utils/extensions.dart';
import 'package:fish_mate/core/widgets/custom_text.dart';
import 'package:fish_mate/features/profile/domain/entities/profile.dart';
import 'package:fish_mate/features/profile/presentation/widgets/menu_list_tile.dart';
import 'package:flutter/material.dart';

class BoatSection extends StatelessWidget {
  const BoatSection({required this.profile, super.key});

  final Profile profile;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 8.0),
          child: CustomText(
            'profile.personal_information.boats'.tr(context),
            type: TextType.h2,
          ),
        ),
        MenuListTile(
          callback: () {},
          text: 'profile.personal_information.add_boat'.tr(context),
          actionIconType: ActionIconType.add,
        ),
      ],
    );
  }
}
