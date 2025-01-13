import 'package:click_and_fish/core/entities/trip_request.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_divider.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/selection_list_tile.dart';
import 'package:click_and_fish/features/publish/presentation/views/children_seat_price_view.dart';
import 'package:click_and_fish/features/publish/presentation/views/provide_equipment_view.dart';
import 'package:flutter/material.dart';

class ChildrenSeatPricingView extends StatelessWidget {
  const ChildrenSeatPricingView({super.key});

  static const routeName = '/publish/children-seat-pricing';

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
              'children_seat_pricing.title'.tr(context),
              type: TextType.h1,
            ),
            const SizedBox(height: 32.0),
            // TODO: dynamically set the currency
            SelectionListTile(
              title: 'children_seat_pricing.normal'.tr(context, translationParams: {
                'amount': '${request.seatPrice} €',
              }),
              onTap: () {
                final updatedRequest = request.copyWith(childSeatPrice: request.seatPrice);
                Navigator.of(context).pushNamed(ProvideEquipmentView.routeName, arguments: [updatedRequest]);
              },
            ),
            const CustomDivider(),
            SelectionListTile(
              title: 'children_seat_pricing.special'.tr(context),
              onTap: () {
                Navigator.of(context).pushNamed(ChildrenSeatPriceView.routeName, arguments: [request]);
              },
            ),
            const CustomDivider(),
            SelectionListTile(
              title: 'children_seat_pricing.free'.tr(context),
              onTap: () {
                final updatedRequest = request.copyWith(childSeatPrice: 0);
                Navigator.of(context).pushNamed(ProvideEquipmentView.routeName, arguments: [updatedRequest]);
              },
            ),
            const CustomDivider(),
          ],
        ),
      ),
    );
  }
}
