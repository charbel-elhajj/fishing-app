import 'package:click_and_fish/core/entities/trip_request.dart';
import 'package:flutter/material.dart';

class TripPriceInputView extends StatelessWidget {
  const TripPriceInputView({super.key});

  static const routeName = '/publish/trip-price';

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as List?;
    final request = args?[0] as TripRequest;

    print(request.nbSeats);

    return Scaffold(
      appBar: AppBar(),
      body: Placeholder(),
    );
  }
}
