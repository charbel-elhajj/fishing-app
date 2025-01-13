import 'package:click_and_fish/core/entities/trip_request.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_divider.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/selection_list_tile.dart';
import 'package:click_and_fish/features/publish/presentation/views/equipment_price_view.dart';
import 'package:click_and_fish/features/publish/presentation/views/trip_publish_form_verification_view.dart';
import 'package:flutter/material.dart';

class EquipmentPricingView extends StatelessWidget {
  const EquipmentPricingView({super.key});

  static const routeName = '/publish/equipment-pricing';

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
              'equipment_pricing.title'.tr(context),
              type: TextType.h1,
            ),
            const SizedBox(height: 24.0),
            SelectionListTile(
              title: 'equipment_pricing.free'.tr(context),
              onTap: () {
                final updatedRequest = request.copyWith(equipmentPrice: 0);
                Navigator.of(context).pushNamed(TripPublishFormVerificationView.routeName, arguments: [updatedRequest]);
              },
            ),
            const CustomDivider(),
            SelectionListTile(
              title: 'equipment_pricing.paid'.tr(context),
              onTap: () {
                Navigator.of(context).pushNamed(EquipmentPriceView.routeName, arguments: [request]);
              },
            ),
            const CustomDivider(),
          ],
        ),
      ),
    );
  }
}
