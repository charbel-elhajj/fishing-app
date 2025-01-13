import 'package:click_and_fish/core/cubits/redirection_cubit.dart';
import 'package:click_and_fish/core/entities/trip_request.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/features/publish/presentation/bloc/publish_information_bloc.dart';
import 'package:click_and_fish/features/publish/presentation/views/boat_selection_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PublishInformationCta extends StatelessWidget {
  const PublishInformationCta({required this.isSubmittable, super.key});

  final bool isSubmittable;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: SizedBox(
        width: double.infinity,
        child: isSubmittable
            ? OutlinedButton(
                onPressed: () => BlocProvider.of<PublishInformationBloc>(context).add(TripSubmitted()),
                child: Text('publish_info.submit_cta'.tr(context)),
              )
            : OutlinedButton(
                onPressed: () => BlocProvider.of<RedirectionCubit>(context).navigateTo(
                  BoatSelectionView.routeName,
                  onPop: (result) {
                    if (result != null && result is TripRequest) {
                      BlocProvider.of<PublishInformationBloc>(context).add(TripReceived(result));
                    }
                  },
                ),
                child: Text('publish_info.cta'.tr(context)),
              ),
      ),
    );
  }
}
