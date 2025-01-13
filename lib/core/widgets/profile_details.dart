import 'package:click_and_fish/core/cubits/settings_cubit.dart';
import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/utils/enums.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/level_tag.dart';
import 'package:click_and_fish/core/widgets/profile_verification_list_tile.dart';
import 'package:click_and_fish/core/widgets/rating.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class ProfileDetails extends StatelessWidget {
  const ProfileDetails({
    required this.name,
    required this.birthDate,
    required this.rating,
    required this.level,
    required this.verifiedId,
    required this.verifiedEmail,
    required this.verifiedPhone,
    required this.description,
    required this.memberSince,
    required this.totalPublishedTrips,
    required this.imageUrl,
    required this.reviewsCount,
    super.key,
  });

  final String name;
  final DateTime birthDate;
  final double rating;
  final Levels level;
  final bool verifiedId;
  final bool verifiedEmail;
  final bool verifiedPhone;
  final String description;
  final DateTime memberSince;
  final int totalPublishedTrips;
  final String imageUrl;
  final int reviewsCount;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: SingleChildScrollView(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _buildMainRow(context),
            SizedBox(height: 16.0),
            _buildLevelRow(context),
            divider,
            _buildProfileVerificationWidget(context),
            divider,
            _buildDescriptionWidget(context),
            divider,
            _buildActivityWidget(context),
            divider,
            _buildReportProfileCta(context),
            SizedBox(height: 16.0),
          ],
        ),
      ),
    );
  }

  Widget _buildReportProfileCta(BuildContext context) {
    return GestureDetector(
      child: CustomText(
        'profile_details.report_profile'.tr(context),
        type: TextType.h4,
        copyWith: TextStyle(color: primaryColor, fontWeight: FontWeight.bold),
      ),
    );
  }

  Widget _buildActivityWidget(BuildContext context) {
    final locale = BlocProvider.of<SettingsCubit>(context).state.locale;
    final dateFormat = DateFormat.yMMMM(locale.toString());
    final formattedDate = dateFormat.format(memberSince);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText('profile_details.member_since'.tr(context, translationParams: {'date': formattedDate})),
        SizedBox(height: 16.0),
        CustomText('profile_details.published_trips'.tr(context, translationParams: {'value': '$totalPublishedTrips'})),
      ],
    );
  }

  Widget _buildDescriptionWidget(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          'profile_details.description'.tr(context, translationParams: {'name': name}),
          type: TextType.h4,
          copyWith: TextStyle(
            fontWeight: FontWeight.bold,
            color: primaryColor,
          ),
        ),
        SizedBox(height: 16.0),
        CustomText(description),
      ],
    );
  }

  Widget _buildProfileVerificationWidget(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          'profile_details.profile_verification'.tr(context, translationParams: {'name': name}),
          type: TextType.h4,
          copyWith: TextStyle(
            fontWeight: FontWeight.bold,
            color: primaryColor,
          ),
        ),
        SizedBox(height: 16.0),
        ProfileVerificationListTile(isVerified: verifiedId, type: VerificationTypes.id),
        SizedBox(height: 8.0),
        ProfileVerificationListTile(isVerified: verifiedEmail, type: VerificationTypes.email),
        SizedBox(height: 8.0),
        ProfileVerificationListTile(isVerified: verifiedPhone, type: VerificationTypes.phone),
      ],
    );
  }

  Widget _buildLevelRow(BuildContext context) {
    return Row(
      children: [
        CustomText(
          'profile_details.level'.tr(context),
          copyWith: TextStyle(fontWeight: FontWeight.bold),
        ),
        SizedBox(width: 8.0),
        LevelTag(level: level),
      ],
    );
  }

  Widget _buildMainRow(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        CircleAvatar(
          backgroundImage: NetworkImage(imageUrl),
          maxRadius: 48,
          minRadius: 30,
        ),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(name, type: TextType.h1),
            CustomText(
              'profile_details.age'.tr(
                context,
                translationParams: {'value': age.toString()},
              ),
              type: TextType.h5,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                Rating(rating: rating),
                SizedBox(width: 12),
                CustomText(
                  'profile_details.ratings_count'.tr(
                    context,
                    translationParams: {'value': reviewsCount.toString()},
                  ),
                  copyWith: TextStyle(color: primaryColor, fontSize: 14.0),
                ),
                SizedBox(width: 12),
                Icon(Icons.arrow_forward_ios, color: primaryColor, size: 14.0)
              ],
            )
          ],
        )
      ],
    );
  }

  int get age => DateTime.now().difference(birthDate).inDays ~/ 365;
  Widget get divider => Padding(
        padding: const EdgeInsets.symmetric(vertical: 16.0),
        child: Divider(color: greyColor),
      );
}
