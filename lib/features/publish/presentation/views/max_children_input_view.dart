import 'package:click_and_fish/core/entities/trip_request.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/number_selector.dart';
import 'package:click_and_fish/features/publish/presentation/views/children_seat_pricing_view.dart';
import 'package:flutter/material.dart';

class MaxChildrenInputView extends StatelessWidget {
  const MaxChildrenInputView({super.key});

  static const routeName = '/publish/max-children';

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as List?;
    final request = args?[0] as TripRequest;

    final max = request.nbSeats! * 2 ~/ 3;
    final min = max == 0 ? 0 : 1;
    return Scaffold(
      appBar: AppBar(),
      body: NumberSelector(
        callback: (value) {
          final updatedRequest = request.copyWith(maxChildren: value);
          Navigator.of(context).pushNamed(ChildrenSeatPricingView.routeName, arguments: [updatedRequest]);
        },
        title: 'max_children.title'.tr(context),
        subtitle: 'max_children.description'.tr(context),
        maxText: 'max_children.max_description'.tr(context),
        ctaText: 'max_children.cta'.tr(context),
        min: min,
        max: max,
      ),
    );
  }
}
