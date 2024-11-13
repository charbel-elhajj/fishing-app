import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/custom_vertical_date_picker.dart';
import 'package:click_and_fish/features/publish/presentation/views/trip_start_time_view.dart';
import 'package:flutter/material.dart';

class TripDateSelectionView extends StatelessWidget {
  const TripDateSelectionView({super.key});

  static const routeName = '/publish/trip-date';

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as List?;
    final request = args?[0];

    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              'trip_date.title'.tr(context),
              type: TextType.h1,
            ),
            const SizedBox(height: 16.0),
            Expanded(
              child: CustomVerticalDatePicker(
                onSelectionChanged: (value) => Navigator.of(context).pushNamed(
                  TripStartTimeView.routeName,
                  arguments: [request, value],
                ),
              ),
            )
          ],
        ),
      ),
    );
  }
}
