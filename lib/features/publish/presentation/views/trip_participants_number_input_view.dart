import 'package:click_and_fish/core/cubits/user_cubit.dart';
import 'package:click_and_fish/core/entities/trip_request.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/number_selector.dart';
import 'package:click_and_fish/features/publish/presentation/views/trip_price_input_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TripParticipantsNumberInputView extends StatelessWidget {
  const TripParticipantsNumberInputView({super.key});

  static const routeName = '/publish/trip-participants-number';

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as List?;
    final request = args?[0] as TripRequest;
    final userDetails = (BlocProvider.of<UserCubit>(context).state as UserLoggedIn).userDetails;
    final boat = userDetails.boats!.where((boat) => boat.id == request.boatId).first;
    final maxSeats = boat.nbSeats - 1;

    return Scaffold(
      appBar: AppBar(),
      body: NumberSelector(
        callback: (value) {
          final updatedRequest = request.copyWith(nbSeats: value);
          Navigator.of(context).pushNamed(TripPriceInputView.routeName, arguments: [updatedRequest]);
        },
        title: 'trip_participants_number.title'.tr(context),
        maxText: 'trip_participants_number.max_description'.tr(context),
        ctaText: 'trip_participants_number.cta'.tr(context),
        min: 1,
        max: maxSeats,
      ),
    );
  }
}
