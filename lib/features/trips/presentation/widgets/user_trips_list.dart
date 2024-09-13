import 'package:click_and_fish/core/entities/trip.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter/widgets.dart';

class UserTripsList extends StatelessWidget {
  const UserTripsList({required this.trips, super.key});

  final List<Trip> trips;

  @override
  Widget build(BuildContext context) {
    if (trips.isEmpty) {
      return Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            Image.asset('assets/images/png/empty-user-trips.png'),
            SizedBox(height: 20),
            CustomText(
              'user_trips.no_trips.title'.tr(context),
              type: TextType.h1,
              copyWith: TextStyle(fontSize: 40),
              textAlign: TextAlign.center,
            ),
            SizedBox(height: 20),
            CustomText(
              'user_trips.no_trips.body_text'.tr(context),
              copyWith: TextStyle(fontSize: 20),
              textAlign: TextAlign.center,
            ),
          ],
        ),
      );
    }
    return Container();
  }
}
