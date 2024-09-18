import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/entities/trip.dart';
import 'package:click_and_fish/features/trip_search/presentation/widgets/duration_timeline.dart';
import 'package:click_and_fish/features/trip_search/presentation/widgets/fisher_row_summary.dart';
import 'package:flutter/material.dart';

class TripListItem extends StatelessWidget {
  const TripListItem({required this.trip, super.key});

  final Trip trip;

  @override
  Widget build(BuildContext context) {
    final sizedBox = SizedBox(height: 8.0);
    final rowSizedBox = SizedBox(width: 4.0);

    return Padding(
      padding: const EdgeInsets.all(8.0),
      child: Container(
        padding: EdgeInsets.all(12.0),
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(8.0),
          boxShadow: [
            BoxShadow(
              color: lightGreyColor,
              spreadRadius: 0.5,
              blurRadius: 5,
              offset: Offset(0, 4),
            ),
          ],
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceBetween,
              children: [
                DurationTimeline(start: trip.startTime, end: trip.endTime),
                CustomText(
                  trip.pricePerPerson.toString(),
                  type: TextType.h4,
                  copyWith: TextStyle(
                    fontWeight: FontWeight.bold,
                    color: primaryColor,
                  ),
                ),
              ],
            ),
            Divider(color: lightGreyColor),
            Row(
              children: [
                Icon(Icons.location_on, color: primaryColor),
                rowSizedBox,
                CustomText(
                  trip.location.description,
                  isMultiline: false,
                  copyWith: TextStyle(color: primaryColor, fontSize: 14.0),
                ),
              ],
            ),
            sizedBox,
            Row(
              children: [
                Icon(Icons.person),
                rowSizedBox,
                CustomText(
                  'search_result.details.places'.tr(
                    context,
                    translationParams: {'value': trip.totalPlaces.toString()},
                  ),
                  copyWith: TextStyle(fontSize: 14.0),
                ),
              ],
            ),
            sizedBox,
            Row(
              children: [
                Icon(Icons.child_care),
                rowSizedBox,
                CustomText(
                  'search_result.details.${trip.areChildrenAccepted ? 'accepts_children' : 'doesnt_accept_children'}'
                      .tr(
                    context,
                    translationParams: {'value': trip.totalPlaces.toString()},
                  ),
                  copyWith: TextStyle(
                    fontSize: 14.0,
                    color: trip.areChildrenAccepted ? null : errorColor,
                  ),
                ),
              ],
            ),
            if (trip.addEquipmentPrice != null) ...[
              sizedBox,
              Row(
                children: [
                  Icon(Icons.check_circle),
                  rowSizedBox,
                  CustomText(
                    'search_result.details.equipment'.tr(
                      context,
                      translationParams: {'value': trip.addEquipmentPrice.toString()},
                    ),
                    copyWith: TextStyle(fontSize: 14.0),
                  ),
                ],
              ),
            ],
            SizedBox(height: 20),
            FisherRowSummary(fisher: trip.publisher),
          ],
        ),
      ),
    );
  }
}
