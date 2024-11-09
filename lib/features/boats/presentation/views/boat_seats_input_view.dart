import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/number_selector.dart';
import 'package:click_and_fish/features/boats/domain/entities/boat_form_request.dart';
import 'package:click_and_fish/features/boats/presentation/views/boat_photos_input_view.dart';
import 'package:flutter/material.dart';

class BoatSeatsInputView extends StatelessWidget {
  const BoatSeatsInputView({super.key});

  static const routeName = '/boat-form/seats';

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as List?;
    final request = args?[0] as BoatFormRequest;
    final source = args?[1];

    return Scaffold(
      appBar: AppBar(),
      body: NumberSelector(
        callback: (value) {
          final updatedRequest = request.copyWith(nbSeats: value);
          Navigator.of(context).pushNamed(BoatPhotosInputView.routeName, arguments: [updatedRequest, source]);
        },
        title: 'boat_seats_input.title'.tr(context),
        ctaText: 'boat_seats_input.cta'.tr(context),
        min: 2,
      ),
    );
  }
}
