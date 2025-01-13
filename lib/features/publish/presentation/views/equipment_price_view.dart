import 'package:click_and_fish/core/cubits/settings_cubit.dart';
import 'package:click_and_fish/core/entities/trip_request.dart';
import 'package:click_and_fish/core/utils/constants.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/number_selector.dart';
import 'package:click_and_fish/features/publish/presentation/views/trip_publish_form_verification_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EquipmentPriceView extends StatelessWidget {
  const EquipmentPriceView({super.key});

  static const routeName = '/publish/equipment-price';

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as List?;
    final request = args?[0] as TripRequest;
    final country = BlocProvider.of<SettingsCubit>(context).state.country;
    final currency = currencies[country];

    return Scaffold(
      appBar: AppBar(),
      body: NumberSelector(
        callback: (value) {
          final updatedRequest = request.copyWith(childSeatPrice: value);
          Navigator.of(context).pushNamed(TripPublishFormVerificationView.routeName, arguments: [updatedRequest]);
        },
        title: 'children_seat_price.title'.tr(context),
        ctaText: 'children_seat_price.cta'.tr(context),
        min: 10,
        unit: currency,
      ),
    );
  }
}
