import 'package:click_and_fish/core/utils/enums.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/utils/navigation_enums.dart';
import 'package:click_and_fish/core/widgets/custom_selector.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/generic_error_dialog.dart';
import 'package:click_and_fish/core/widgets/generic_success_dialog.dart';
import 'package:click_and_fish/core/widgets/loader.dart';
import 'package:click_and_fish/features/profile/presentation/bloc/identity_proof_upload_bloc.dart';
import 'package:click_and_fish/features/profile/presentation/views/identity_verification_view.dart';
import 'package:click_and_fish/features/profile/presentation/views/optional_information_integration_view.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class IdentityProofUploadView extends StatelessWidget {
  const IdentityProofUploadView({super.key});

  static const routeName = '/optional-info/id-verification/proof';

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as List?;
    final fullName = args?[0] as String;
    final source = args?[1] as IdentityProofSubmissionProofSource;

    return BlocProvider(
      create: (context) => getIt<IdentityProofUploadBloc>()..add(PageLoaded(fullName)),
      child: Scaffold(
        appBar: AppBar(),
        body: BlocListener<IdentityProofUploadBloc, IdentityProofUploadState>(
          listener: (context, state) {
            if (state is SubmitError) {
              _showSubmitErrorDialog(context);
            } else if (state is SubmitSuccess) {
              _showSuccessDialog(context, source);
            }
          },
          child: BlocBuilder<IdentityProofUploadBloc, IdentityProofUploadState>(
            builder: (context, state) {
              if (state is IdentityProofUploadInitial) {
                return Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        'id_proof_upload.title'.tr(context),
                        type: TextType.h1,
                      ),
                      const SizedBox(height: 32.0),
                      Expanded(
                        child: CustomSelector<IdProofTypes>(
                          onSelection: (value) => BlocProvider.of<IdentityProofUploadBloc>(context).add(
                            IdentityProofTypeSelected(value),
                          ),
                          display: (v) => v.displayTitle(context),
                          subtitleDisplay: (v) => v.displaySubtitle(context),
                          items: IdProofTypes.values,
                        ),
                      ),
                    ],
                  ),
                );
              } else {
                return Center(child: Loader());
              }
            },
          ),
        ),
      ),
    );
  }

  void _showSubmitErrorDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => GenericErrorDialog(
        bodyText: 'id_proof_upload.submit.error_dialog.message'.tr(context),
        ctaText: 'id_proof_upload.submit.error_dialog.cta'.tr(context),
        dismissCallback: () {
          Navigator.pop(context);
        },
      ),
    );
  }

  void _showSuccessDialog(BuildContext context, IdentityProofSubmissionProofSource source) {
    showDialog(
      barrierDismissible: false,
      context: context,
      builder: (_) => GenericSuccessDialog(
        bodyText: 'id_proof_upload.submit.success_dialog.message'.tr(context),
        ctaText: 'id_proof_upload.submit.success_dialog.cta'.tr(context),
        dismissCallback: () {
          Navigator.of(context).popUntil(ModalRoute.withName(IdentityVerificationView.routeName));
          switch (source) {
            case IdentityProofSubmissionProofSource.optionInfo:
              Navigator.of(context).pushReplacementNamed(OptionalInformationIntegrationView.routeName);
            case IdentityProofSubmissionProofSource.profile:
              Navigator.pop(context);
          }
        },
      ),
    );
  }
}
