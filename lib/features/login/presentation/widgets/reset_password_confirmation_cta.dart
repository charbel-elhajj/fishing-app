import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/features/login/presentation/bloc/reset_password_confirmation_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ResetPasswordConfirmationCta extends StatelessWidget {
  const ResetPasswordConfirmationCta({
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
          BlocProvider.of<ResetPasswordConfirmationBloc>(context).add(
            ResetPasswordConfirmationSent(
              formKey,
              codeController.text,
            ),
          );
        },
        child: Text('reset_password_confirmation.cta'.tr(context)),
      ),
    );
  }
}
