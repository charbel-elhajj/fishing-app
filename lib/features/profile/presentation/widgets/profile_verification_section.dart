import 'package:click_and_fish/core/cubits/redirection_cubit.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/utils/navigation_enums.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/features/profile/domain/entities/profile.dart';
import 'package:click_and_fish/features/profile/presentation/views/identity_verification_view.dart';
import 'package:click_and_fish/features/profile/presentation/widgets/menu_list_tile.dart';
import 'package:click_and_fish/features/signup/presentation/views/email_confirmation_view.dart';
import 'package:click_and_fish/features/signup/presentation/views/phone_number_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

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
          callback: () {
            BlocProvider.of<RedirectionCubit>(context).navigateTo(
              IdentityVerificationView.routeName,
              arguments: [IdentityProofSubmissionProofSource.profile],
            );
          },
          text: 'profile.personal_information.verify_id'.tr(context),
          actionIconType: ActionIconType.add,
        ),
        MenuListTile(
          callback: () {
            BlocProvider.of<RedirectionCubit>(context).navigateTo(
              EmailConfirmationView.routeName,
              arguments: [EmailConfirmationSource.profile],
            );
          },
          text: 'profile.personal_information.confirm_email'.tr(context),
          actionIconType: ActionIconType.add,
        ),
        MenuListTile(
          callback: () {
            BlocProvider.of<RedirectionCubit>(context).navigateTo(
              PhoneNumberView.routeName,
              arguments: [PhoneNumberInputSource.profile],
            );
          },
          text: 'profile.personal_information.confirm_phone'.tr(context),
          actionIconType: ActionIconType.add,
        ),
      ],
    );
  }
}
