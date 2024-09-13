import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/features/login/presentation/views/email_login_view.dart';
import 'package:flutter/material.dart';

class ResetPasswordValidationDialog extends StatelessWidget {
  const ResetPasswordValidationDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      contentPadding: const EdgeInsets.all(16.0),
      content: CustomText('reset_password_validation.dialog.text'.tr(context)),
      actionsPadding: const EdgeInsets.all(16.0),
      actions: [
        TextButton(
          onPressed: () => Navigator.of(context).popUntil(ModalRoute.withName(EmailLoginView.routeName)),
          child: Text('reset_password_validation.dialog.cta'.tr(context)),
        ),
      ],
    );
  }
}
