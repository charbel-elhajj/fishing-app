import 'package:click_and_fish/core/cubits/settings_cubit.dart';
import 'package:click_and_fish/core/entities/trip_request.dart';
import 'package:click_and_fish/core/utils/constants.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/number_selector.dart';
import 'package:click_and_fish/features/publish/presentation/views/provide_equipment_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ChildrenSeatPriceView extends StatelessWidget {
  const ChildrenSeatPriceView({super.key});

  static const routeName = '/publish/children-seat-price';

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as List?;
    final request = args?[0] as TripRequest;
    final country = BlocProvider.of<SettingsCubit>(context).state.country;
    final currency = currencies[country];
    final max = request.seatPrice!;
    final min = max < 15 ? max : 15;

    return Scaffold(
      appBar: AppBar(),
      body: NumberSelector(
        callback: (value) {
          final updatedRequest = request.copyWith(childSeatPrice: value);
          Navigator.of(context).pushNamed(ProvideEquipmentView.routeName, arguments: [updatedRequest]);
        },
        title: 'children_seat_price.title'.tr(context),
        ctaText: 'children_seat_price.cta'.tr(context),
        min: min,
        max: max,
        unit: currency,
      ),
    );
  }
}
