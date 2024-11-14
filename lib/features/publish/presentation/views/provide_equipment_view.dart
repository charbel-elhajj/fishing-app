import 'package:click_and_fish/core/entities/trip_request.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_divider.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/selection_list_tile.dart';
import 'package:click_and_fish/features/publish/presentation/views/max_children_input_view.dart';
import 'package:click_and_fish/features/publish/presentation/views/trip_publish_form_verification_view.dart';
import 'package:flutter/material.dart';

class ProvideEquipmentView extends StatelessWidget {
  const ProvideEquipmentView({super.key});

  static const routeName = '/publish/provide-equipment';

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
              'provide_equipment.title'.tr(context),
              type: TextType.h1,
            ),
            const SizedBox(height: 24.0),
            SelectionListTile(
              title: 'provide_equipment.yes'.tr(context),
              onTap: () {
                final updatedRequest = request.copyWith(providesEquipment: true);
                Navigator.of(context).pushNamed(MaxChildrenInputView.routeName, arguments: [updatedRequest]);
              },
            ),
            const CustomDivider(),
            SelectionListTile(
              title: 'provide_equipment.no'.tr(context),
              onTap: () {
                final updatedRequest = request.copyWith(providesEquipment: false);
                Navigator.of(context).pushNamed(TripPublishFormVerificationView.routeName, arguments: [updatedRequest]);
              },
            ),
            const CustomDivider(),
          ],
        ),
      ),
    );
  }
}
