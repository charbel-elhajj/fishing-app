import 'package:click_and_fish/core/utils/enums.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/utils/navigation_enums.dart';
import 'package:click_and_fish/core/utils/show_selection_modal.dart';
import 'package:click_and_fish/core/widgets/generic_error_dialog.dart';
import 'package:click_and_fish/core/widgets/generic_success_dialog.dart';
import 'package:click_and_fish/core/widgets/loader.dart';
import 'package:click_and_fish/features/profile/presentation/bloc/profile_picture_input_bloc.dart';
import 'package:click_and_fish/features/profile/presentation/views/optional_information_integration_view.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ProfilePictureInputView extends StatelessWidget {
  const ProfilePictureInputView({super.key});

  static const routeName = '/optional-info/profile-picture';

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as List?;
    final source = args?[0] as ProfilePictureUpdateSource? ?? ProfilePictureUpdateSource.profile;
    final size = MediaQuery.of(context).size;

    return BlocProvider(
      create: (context) => getIt<ProfilePictureInputBloc>(),
      child: BlocListener<ProfilePictureInputBloc, ProfilePictureInputState>(
        listener: (context, state) {
          if (state is UploadError) {
            _showUploadErrorDialog(context);
          } else if (state is SubmitError) {
            _showSubmitErrorDialog(context);
          } else if (state is SubmitSuccess) {
            _showSuccessDialog(context, source);
          }
        },
        child: BlocBuilder<ProfilePictureInputBloc, ProfilePictureInputState>(
          builder: (context, state) {
            return Scaffold(
              appBar: AppBar(),
              body: BlocBuilder<ProfilePictureInputBloc, ProfilePictureInputState>(
                builder: (context, state) {
                  if (state is ProfilePictureInputInitial) {
                    return Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          SizedBox(height: size.height / 10),
                          Center(
                            child: CircleAvatar(
                              foregroundImage: AssetImage(
                                state.hasPhoto ? state.photo!.path : 'assets/images/png/account-default.png',
                              ),
                              radius: size.width / 4,
                            ),
                          ),
                          Expanded(child: Container()),
                          if (!state.hasPhoto)
                            SizedBox(
                              width: double.infinity,
                              child: OutlinedButton(
                                onPressed: () => _showSelectionModal(context),
                                child: Text('profile_picture_input.cta'.tr(context)),
                              ),
                            ),
                          if (state.hasPhoto) ...[
                            SizedBox(
                              width: double.infinity,
                              child: TextButton(
                                onPressed: () => _showSelectionModal(context),
                                child: Text('profile_picture_input.change_cta'.tr(context)),
                              ),
                            ),
                            const SizedBox(height: 16.0),
                            SizedBox(
                              width: double.infinity,
                              child: OutlinedButton(
                                onPressed: () {
                                  BlocProvider.of<ProfilePictureInputBloc>(context)..add(SubmitButtonPressed());
                                },
                                child: Text('profile_picture_input.continue'.tr(context)),
                              ),
                            ),
                          ],
                          const SizedBox(height: 16.0),
                        ],
                      ),
                    );
                  } else {
                    return Center(child: Loader());
                  }
                },
              ),
            );
          },
        ),
      ),
    );
  }

  void _showSelectionModal(BuildContext context) {
    showSelectionModal(
      context,
      () => BlocProvider.of<ProfilePictureInputBloc>(context).add(UploadMethodSelected(ImageUploadMethod.camera)),
      () => BlocProvider.of<ProfilePictureInputBloc>(context).add(UploadMethodSelected(ImageUploadMethod.gallery)),
    );
  }

  void _showUploadErrorDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => GenericErrorDialog(
        bodyText: 'profile_picture_input.error_dialog.message'.tr(context),
        ctaText: 'profile_picture_input.error_dialog.cta'.tr(context),
        dismissCallback: () {
          Navigator.pop(context);
        },
      ),
    );
  }

  void _showSubmitErrorDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => GenericErrorDialog(
        bodyText: 'profile_picture_input.submit.error_dialog.message'.tr(context),
        ctaText: 'profile_picture_input.submit.error_dialog.cta'.tr(context),
        dismissCallback: () {
          Navigator.pop(context);
        },
      ),
    );
  }

  void _showSuccessDialog(BuildContext context, ProfilePictureUpdateSource source) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (_) => GenericSuccessDialog(
        bodyText: 'profile_picture_input.submit.success_dialog.message'.tr(context),
        ctaText: 'profile_picture_input.submit.success_dialog.cta'.tr(context),
        dismissCallback: () {
          Navigator.pop(context);
          switch (source) {
            case ProfilePictureUpdateSource.optionInfo:
              Navigator.of(context).pushReplacementNamed(OptionalInformationIntegrationView.routeName);
            case ProfilePictureUpdateSource.profile:
              Navigator.pop(context);
          }
        },
      ),
    );
  }
}
