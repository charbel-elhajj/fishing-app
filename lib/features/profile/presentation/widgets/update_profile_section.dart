import 'package:click_and_fish/core/cubits/redirection_cubit.dart';
import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/utils/navigation_enums.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/level_tag.dart';
import 'package:click_and_fish/features/profile/domain/entities/profile.dart';
import 'package:click_and_fish/features/profile/presentation/views/profile_details_view.dart';
import 'package:click_and_fish/features/profile/presentation/views/profile_picture_input_view.dart';
import 'package:click_and_fish/features/profile/presentation/widgets/menu_list_tile.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UpdateProfileSection extends StatelessWidget {
  const UpdateProfileSection({required this.profile, super.key});

  final Profile profile;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        ListTile(
          contentPadding: EdgeInsets.all(0),
          leading: CircleAvatar(backgroundImage: NetworkImage(profile.imageUrl)),
          title: CustomText(
            profile.fullName,
            copyWith: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.0),
          ),
          subtitle: LevelTag(level: profile.level),
          trailing: Icon(
            Icons.arrow_forward_ios,
            color: primaryColor,
          ),
          onTap: () => Navigator.of(context).pushNamed(ProfileDetailsView.routeName, arguments: [profile]),
        ),
        MenuListTile(
          callback: () {
            BlocProvider.of<RedirectionCubit>(context).navigateTo(
              ProfilePictureInputView.routeName,
              arguments: [ProfilePictureUpdateSource.profile],
            );
          },
          text: 'profile.personal_information.update_profile_picture'.tr(context),
          hasArrow: false,
        ),
        MenuListTile(
          callback: () {},
          text: 'profile.personal_information.update_personal_information'.tr(context),
          hasArrow: false,
        ),
      ],
    );
  }
}
