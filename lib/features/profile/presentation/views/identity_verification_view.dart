import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/utils/navigation_enums.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/features/profile/presentation/bloc/identity_verification_bloc.dart';
import 'package:click_and_fish/features/profile/presentation/views/identity_proof_upload_view.dart';
import 'package:click_and_fish/features/profile/presentation/widgets/identity_verification_cta.dart';
import 'package:click_and_fish/features/profile/presentation/widgets/identity_verification_form.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class IdentityVerificationView extends StatelessWidget {
  IdentityVerificationView({super.key});

  static const routeName = '/optional-info/id-verification/name';

  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as List?;
    final source = args?[0] as IdentityProofSubmissionProofSource? ?? IdentityProofSubmissionProofSource.profile;

    return BlocProvider(
      create: (context) => getIt<IdentityVerificationBloc>(),
      child: Builder(builder: (context) {
        _firstNameController.text = BlocProvider.of<IdentityVerificationBloc>(context).initialFirstName;
        _lastNameController.text = BlocProvider.of<IdentityVerificationBloc>(context).initialLastName;

        return Scaffold(
          appBar: AppBar(),
          body: BlocListener<IdentityVerificationBloc, IdentityVerificationState>(
            listener: (context, state) {
              if (state is SubmittingForm) {
                Navigator.of(context).pushNamed(IdentityProofUploadView.routeName, arguments: [state.fullName, source]);
              }
            },
            child: BlocBuilder<IdentityVerificationBloc, IdentityVerificationState>(
              builder: (context, state) {
                return Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        'id_verification_name.title'.tr(context),
                        type: TextType.h1,
                      ),
                      const SizedBox(height: 32.0),
                      IdentityVerificationForm(
                        formKey: _formKey,
                        firstNameController: _firstNameController,
                        lastNameController: _lastNameController,
                      ),
                      Expanded(child: Container()),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 16.0),
                        child: IdentityVerificationCta(
                          formKey: _formKey,
                          firstNameController: _firstNameController,
                          lastNameController: _lastNameController,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        );
      }),
    );
  }
}
