import 'package:click_and_fish/core/widgets/profile_details.dart';
import 'package:click_and_fish/features/profile/domain/entities/profile.dart';
import 'package:flutter/material.dart';

class ProfileDetailsView extends StatelessWidget {
  const ProfileDetailsView({super.key});
  static const routeName = '/main/profile/details';

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as List;
    final profile = args[0] as Profile;

    return Scaffold(
      appBar: AppBar(),
      body: SafeArea(
        child: ProfileDetails(
          name: profile.fullName,
          birthDate: profile.birthDate,
          rating: profile.rating ?? 0,
          level: profile.level,
          verifiedId: profile.verifiedId,
          verifiedEmail: profile.verifiedEmail,
          verifiedPhone: profile.verifiedPhone,
          description: profile.description,
          memberSince: profile.memberSince,
          totalPublishedTrips: profile.totalPublishedTrips,
          imageUrl: profile.imageUrl,
          reviewsCount: 4,
        ),
      ),
    );
  }
}
