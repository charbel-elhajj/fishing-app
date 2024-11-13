import 'package:click_and_fish/core/entities/trip_request.dart';
import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/style/text_style.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/features/publish/presentation/views/trip_level_selection_view.dart';
import 'package:flutter/material.dart';

class TripDescriptionView extends StatelessWidget {
  TripDescriptionView({super.key});

  static const routeName = '/publish/trip-description';
  final controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as List?;
    final request = args?[0] as TripRequest;

    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              'trip_description.title'.tr(context),
              type: TextType.h1,
            ),
            const SizedBox(height: 32.0),
            TextFormField(
              controller: controller,
              decoration: InputDecoration(
                hintText: 'trip_description.hint'.tr(context),
                hintStyle: bodyStyle.copyWith(color: greyColor),
              ),
              keyboardType: TextInputType.multiline,
              maxLength: 150,
              maxLines: 5,
            ),
            Expanded(child: Container()),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  if (controller.text.isNotEmpty) {
                    final updatedRequest = request.copyWith(description: controller.text);
                    Navigator.of(context).pushNamed(TripLevelSelectionView.routeName, arguments: [updatedRequest]);
                  }
                },
                child: Text('trip_description.cta'.tr(context)),
              ),
            ),
            const SizedBox(height: 16.0),
            SizedBox(
              width: double.infinity,
              child: TextButton(
                onPressed: () {
                  Navigator.of(context).pushNamed(TripLevelSelectionView.routeName, arguments: [request]);
                },
                child: Text('trip_description.skip'.tr(context)),
              ),
            ),
            const SizedBox(height: 16.0),
          ],
        ),
      ),
    );
  }
}
