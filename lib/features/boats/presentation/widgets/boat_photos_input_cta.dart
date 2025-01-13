import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/features/boats/presentation/bloc/boat_photos_input_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BoatPhotosInputCta extends StatelessWidget {
  const BoatPhotosInputCta({
    required this.state,
    super.key,
  });

  final AddingPhotos state;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: state.hasPhotos
          ? OutlinedButton(
              onPressed: () => BlocProvider.of<BoatPhotosInputBloc>(context).add(BoatPhotosSubmitted()),
              child: Text('boat_photos_input.cta'.tr(context)),
            )
          : TextButton(
              onPressed: () => BlocProvider.of<BoatPhotosInputBloc>(context).add(BoatPhotosSubmitted()),
              child: Text('boat_photos_input.skip'.tr(context)),
            ),
    );
  }
}
