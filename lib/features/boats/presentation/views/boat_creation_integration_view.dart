import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/utils/navigation_enums.dart';
import 'package:click_and_fish/core/widgets/generic_error_dialog.dart';
import 'package:click_and_fish/core/widgets/generic_success_dialog.dart';
import 'package:click_and_fish/core/widgets/loader.dart';
import 'package:click_and_fish/features/boats/domain/entities/boat_form_request.dart';
import 'package:click_and_fish/features/boats/presentation/bloc/boat_creation_integration_bloc.dart';
import 'package:click_and_fish/features/boats/presentation/views/boat_type_selection_view.dart';
import 'package:click_and_fish/features/signup/presentation/views/mandatory_information_integration_view.dart';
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
    final source = args?[1] as BoatCreationSource;

    return BlocProvider(
      create: (context) => getIt<BoatCreationIntegrationBloc>()..add(PageLoaded(request)),
      child: BlocListener<BoatCreationIntegrationBloc, BoatCreationIntegrationState>(
        listener: (context, state) {
          if (state is Succeeded) {
            _showSuccessDialog(context, source);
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

  void _showSuccessDialog(BuildContext context, BoatCreationSource source) {
    showDialog(
      context: context,
      builder: (_) => GenericSuccessDialog(
        bodyText: 'boat_submission.success_dialog.message'.tr(context),
        ctaText: 'boat_submission.success_dialog.ok'.tr(context),
        dismissCallback: () {
          Navigator.of(context).popUntil(ModalRoute.withName(BoatTypeSelectionView.routeName));
          switch (source) {
            case BoatCreationSource.mandatoryInfo:
              Navigator.of(context).pushReplacementNamed(MandatoryInformationIntegrationView.routeName);
            case BoatCreationSource.profile:
            case BoatCreationSource.publish:
              Navigator.of(context).pop();
          }
        },
      ),
      barrierDismissible: false,
    );
  }
}
