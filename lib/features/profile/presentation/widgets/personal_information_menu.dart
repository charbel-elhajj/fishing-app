import 'package:fish_mate/core/style/colors.dart';
import 'package:fish_mate/features/profile/domain/entities/profile.dart';
import 'package:fish_mate/features/profile/presentation/widgets/about_section.dart';
import 'package:fish_mate/features/profile/presentation/widgets/boats_section.dart';
import 'package:fish_mate/features/profile/presentation/widgets/profile_verification_section.dart';
import 'package:fish_mate/features/profile/presentation/widgets/update_profile_section.dart';
import 'package:flutter/material.dart';

class PersonalInformationMenu extends StatelessWidget {
  const PersonalInformationMenu({required this.profile, super.key});

  final Profile profile;

  @override
  Widget build(BuildContext context) {
    final divider = Divider(color: greyColor);
    return ListView(
      padding: EdgeInsets.symmetric(horizontal: 16.0),
      children: [
        UpdateProfileSection(profile: profile),
        divider,
        ProfileVerificationSection(profile: profile),
        divider,
        AboutSection(profile: profile),
        divider,
        BoatSection(profile: profile),
      ],
    );
  }
}
