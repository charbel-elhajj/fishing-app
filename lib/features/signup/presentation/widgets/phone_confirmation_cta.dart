import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/features/signup/presentation/bloc/phone_confirmation_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PhoneConfirmationCta extends StatelessWidget {
  const PhoneConfirmationCta({
    required this.formKey,
    required this.codeController,
    super.key,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController codeController;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: () {
          BlocProvider.of<PhoneConfirmationBloc>(context).add(
            PhoneConfirmationSent(
              formKey,
              codeController.text,
            ),
          );
        },
        child: Text('phone_confirmation.cta'.tr(context)),
      ),
    );
  }
}
