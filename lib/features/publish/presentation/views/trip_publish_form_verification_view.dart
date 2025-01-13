import 'package:click_and_fish/core/entities/trip_request.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/generic_error_dialog.dart';
import 'package:click_and_fish/core/widgets/loader.dart';
import 'package:click_and_fish/features/publish/presentation/bloc/trip_publish_form_verification_bloc.dart';
import 'package:click_and_fish/features/publish/presentation/views/boat_selection_view.dart';
import 'package:click_and_fish/features/publish/presentation/views/publish_information_view.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TripPublishFormVerificationView extends StatelessWidget {
  const TripPublishFormVerificationView({super.key});

  static const routeName = '/publish/trip-publish-form-verification';

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as List?;
    final request = args?[0] as TripRequest;

    return BlocProvider(
      create: (context) => getIt<TripPublishFormVerificationBloc>()..add(PageLoaded(request)),
      child: Scaffold(
        body: BlocListener<TripPublishFormVerificationBloc, TripPublishFormVerificationState>(
          listener: (context, state) {
            if (state is FormCompletionSuccess) {
              Navigator.popUntil(context, ModalRoute.withName(BoatSelectionView.routeName));
              Navigator.pushReplacementNamed(context, PublishInformationView.routeName, arguments: [request]);
            } else if (state is FormCompletionFailure) {
              showDialog(
                context: context,
                barrierDismissible: false,
                builder: (_) => GenericErrorDialog(
                  bodyText: 'publish_form_verification.error_dialog.title'.tr(context),
                  ctaText: 'publish_form_verification.error_dialog.cta'.tr(context),
                  dismissCallback: () {
                    Navigator.popUntil(context, ModalRoute.withName(BoatSelectionView.routeName));
                  },
                ),
              );
            }
          },
          child: Center(
            child: Loader(),
          ),
        ),
      ),
    );
  }
}
