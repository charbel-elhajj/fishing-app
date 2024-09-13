import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/features/login/presentation/views/reset_password_confirmation_view.dart';
import 'package:flutter/material.dart';

class ResetPasswordSentView extends StatelessWidget {
  const ResetPasswordSentView({super.key});

  static const routeName = '/connection/reset-password-sent';

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as List;

    return Scaffold(
      backgroundColor: Theme.of(context).colorScheme.secondary,
      appBar: AppBar(backgroundColor: Theme.of(context).colorScheme.secondary),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          children: [
            Image.asset(
              'assets/images/png/email-sent.png',
              width: double.infinity,
              fit: BoxFit.cover,
            ),
            const SizedBox(height: 32.0),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 8.0),
              child: CustomText(
                'reset_password_sent.title'.tr(context),
                type: TextType.h1,
                textAlign: TextAlign.center,
              ),
            ),
            Expanded(child: Container()),
            Padding(
              padding: const EdgeInsets.only(bottom: 16.0),
              child: SizedBox(
                width: double.infinity,
                child: TextButton(
                  onPressed: () => Navigator.of(context).pushNamed(
                    ResetPasswordConfirmationView.routeName,
                    arguments: args,
                  ),
                  child: Text('reset_password_sent.cta'.tr(context)),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
