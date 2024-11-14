import 'package:click_and_fish/core/entities/trip_request.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_divider.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/selection_list_tile.dart';
import 'package:click_and_fish/features/publish/presentation/views/max_children_input_view.dart';
import 'package:click_and_fish/features/publish/presentation/views/provide_equipment_view.dart';
import 'package:flutter/material.dart';

class AcceptChildrenView extends StatelessWidget {
  const AcceptChildrenView({super.key});

  static const routeName = '/publish/accept-children';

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
              'accept_children.title'.tr(context),
              type: TextType.h1,
            ),
            const SizedBox(height: 8.0),
            CustomText('accept_children.subtitle'.tr(context)),
            const SizedBox(height: 24.0),
            SelectionListTile(
              title: 'accept_children.yes'.tr(context),
              onTap: () {
                final updatedRequest = request.copyWith(acceptsChildren: true);
                Navigator.of(context).pushNamed(MaxChildrenInputView.routeName, arguments: [updatedRequest]);
              },
            ),
            const CustomDivider(),
            SelectionListTile(
              title: 'accept_children.no'.tr(context),
              onTap: () {
                final updatedRequest = request.copyWith(maxChildren: 0, acceptsChildren: false);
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
