import 'package:click_and_fish/core/utils/navigation_enums.dart';
import 'package:click_and_fish/core/widgets/loader.dart';
import 'package:click_and_fish/features/profile/presentation/bloc/optional_information_integration_bloc.dart';
import 'package:click_and_fish/features/profile/presentation/views/identity_verification_view.dart';
import 'package:click_and_fish/features/profile/presentation/views/profile_picture_input_view.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class OptionalInformationIntegrationView extends StatelessWidget {
  const OptionalInformationIntegrationView({super.key});

  static const routeName = '/optional-info/integration';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<OptionalInformationIntegrationBloc>()..add(PageLoaded()),
      child: BlocListener<OptionalInformationIntegrationBloc, OptionalInformationIntegrationState>(
        listener: (context, state) {
          if (state is TransitionningToProfilePicture) {
            Navigator.of(context).pushReplacementNamed(
              ProfilePictureInputView.routeName,
              arguments: [ProfilePictureUpdateSource.optionInfo],
            );
          } else if (state is TransitionningToIdVerification) {
            Navigator.of(context).pushReplacementNamed(
              IdentityVerificationView.routeName,
              arguments: [IdentityProofSubmissionProofSource.optionInfo],
            );
          } else if (state is InfoComplete) {
            Navigator.pop(context);
          }
        },
        child: Scaffold(
          appBar: AppBar(),
          body: Center(child: Loader()),
        ),
      ),
    );
  }
}
