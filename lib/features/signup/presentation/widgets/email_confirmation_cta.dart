import 'package:fish_mate/core/utils/extensions.dart';
import 'package:fish_mate/features/signup/presentation/bloc/email_confirmation_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EmailConfirmationCta extends StatelessWidget {
  const EmailConfirmationCta({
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
          BlocProvider.of<EmailConfirmationBloc>(context).add(
            EmailConfirmationSent(
              formKey,
              codeController.text,
            ),
          );
        },
        child: Text('email_confirmation.cta'.tr(context)),
      ),
    );
  }
}
