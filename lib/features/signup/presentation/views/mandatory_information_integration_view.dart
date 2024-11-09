import 'package:click_and_fish/core/utils/navigation_enums.dart';
import 'package:click_and_fish/core/widgets/loader.dart';
import 'package:click_and_fish/features/boats/presentation/views/boat_type_selection_view.dart';
import 'package:click_and_fish/features/signup/presentation/bloc/mandatory_information_integration_bloc.dart';
import 'package:click_and_fish/features/signup/presentation/views/email_confirmation_view.dart';
import 'package:click_and_fish/features/signup/presentation/views/phone_number_view.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MandatoryInformationIntegrationView extends StatelessWidget {
  const MandatoryInformationIntegrationView({super.key});

  static const routeName = '/mandatory-info/integration';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<MandatoryInformationIntegrationBloc>()..add(PageLoaded()),
      child: BlocListener<MandatoryInformationIntegrationBloc, MandatoryInformationIntegrationState>(
        listener: (context, state) {
          if (state is TransitionningToEmail) {
            Navigator.pushReplacementNamed(
              context,
              EmailConfirmationView.routeName,
              arguments: [EmailConfirmationSource.mandatoryInfo],
            );
          } else if (state is TransitionningToPhone) {
            Navigator.pushReplacementNamed(
              context,
              PhoneNumberView.routeName,
              arguments: [PhoneNumberInputSource.mandatoryInfo],
            );
          } else if (state is TransitionningToBoat) {
            Navigator.pushReplacementNamed(
              context,
              BoatTypeSelectionView.routeName,
              arguments: [BoatCreationSource.mandatoryInfo],
            );
          } else if (state is InfoComplete) {
            Navigator.pop(context);
          }
        },
        child: Scaffold(
          appBar: AppBar(),
          body: Center(
            child: Loader(),
          ),
        ),
      ),
    );
  }
}
