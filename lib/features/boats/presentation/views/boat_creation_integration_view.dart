import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/generic_error_dialog.dart';
import 'package:click_and_fish/core/widgets/loader.dart';
import 'package:click_and_fish/features/boats/domain/entities/boat_form_request.dart';
import 'package:click_and_fish/features/boats/presentation/bloc/boat_creation_integration_bloc.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BoatCreationIntegrationView extends StatelessWidget {
  const BoatCreationIntegrationView({super.key});

  static const routeName = '/boat-form/submit';

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as List?;
    final request = args?[0] as BoatFormRequest;

    return BlocProvider(
      create: (context) => getIt<BoatCreationIntegrationBloc>()..add(PageLoaded(request)),
      child: BlocListener<BoatCreationIntegrationBloc, BoatCreationIntegrationState>(
        listener: (context, state) {
          if (state is Succeeded) {
            // TODO: implement listener
          } else if (state is ShowingError) {
            _showErrorDialog(context);
          }
        },
        child: Scaffold(
          body: Center(
            child: Loader(),
          ),
        ),
      ),
    );
  }

  void _showErrorDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => GenericErrorDialog(
        bodyText: 'boat_submission.error_dialog.message'.tr(context),
        ctaText: 'boat_submission.error_dialog.ok'.tr(context),
        dismissCallback: () {
          Navigator.pop(context);
          Navigator.pop(context);
        },
      ),
      barrierDismissible: false,
    );
  }
}
