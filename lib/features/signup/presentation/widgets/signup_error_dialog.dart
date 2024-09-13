import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/features/signup/presentation/views/signup_method_selection_view.dart';
import 'package:flutter/material.dart';

class SignupErrorDialog extends StatelessWidget {
  const SignupErrorDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      icon: Icon(
        Icons.error,
        color: errorColor,
        size: 32,
      ),
      contentPadding: const EdgeInsets.all(16.0),
      content: CustomText(
        'signup_submission.error_dialog.message'.tr(context),
        textAlign: TextAlign.center,
      ),
      actionsPadding: const EdgeInsets.all(16.0),
      actions: [
        TextButton(
          onPressed: () => Navigator.popUntil(context, ModalRoute.withName(SignupMethodSelectionView.routeName)),
          child: CustomText('signup_submission.error_dialog.ok'.tr(context)),
        ),
      ],
    );
  }
}
