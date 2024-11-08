import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/features/profile/presentation/bloc/identity_verification_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class IdentityVerificationCta extends StatelessWidget {
  const IdentityVerificationCta({
    required this.formKey,
    required this.firstNameController,
    required this.lastNameController,
    super.key,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController firstNameController;
  final TextEditingController lastNameController;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: () {
          BlocProvider.of<IdentityVerificationBloc>(context).add(
            SubmitButtonPressed(
              formKey,
              firstNameController.text,
              lastNameController.text,
            ),
          );
        },
        child: Text('id_verification_name.cta'.tr(context)),
      ),
    );
  }
}
