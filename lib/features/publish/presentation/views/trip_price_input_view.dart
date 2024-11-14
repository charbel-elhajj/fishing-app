import 'package:click_and_fish/core/cubits/settings_cubit.dart';
import 'package:click_and_fish/core/entities/trip_request.dart';
import 'package:click_and_fish/core/utils/constants.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/number_selector.dart';
import 'package:click_and_fish/features/publish/presentation/views/accept_children_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TripPriceInputView extends StatelessWidget {
  const TripPriceInputView({super.key});

  static const routeName = '/publish/trip-price';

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
          final updatedRequest = request.copyWith(seatPrice: value);
          Navigator.of(context).pushNamed(AcceptChildrenView.routeName, arguments: [updatedRequest]);
        },
        title: 'trip_price.title'.tr(context),
        ctaText: 'trip_price.cta'.tr(context),
        min: 20,
        max: 50,
        unit: currency,
      ),
    );
  }
}
