import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/generic_error_dialog.dart';
import 'package:click_and_fish/features/signup/presentation/views/agreements_view.dart';
import 'package:flutter/material.dart';

class SignupErrorDialog extends StatelessWidget {
  const SignupErrorDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return GenericErrorDialog(
      bodyText: 'signup_submission.error_dialog.message'.tr(context),
      ctaText: 'signup_submission.error_dialog.ok'.tr(context),
      dismissCallback: () => Navigator.popUntil(context, ModalRoute.withName(AgreementsView.routeName)),
    );
  }
}
