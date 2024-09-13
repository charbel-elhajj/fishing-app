import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/hyper_link.dart';
import 'package:click_and_fish/features/login/presentation/views/reset_password_view.dart';
import 'package:flutter/material.dart';

class ForgotPasswordLink extends StatelessWidget {
  const ForgotPasswordLink({super.key});

  @override
  Widget build(BuildContext context) {
    return HyperLink(
      'email_login.forgot_password'.tr(context),
      callback: () => Navigator.pushNamed(context, ResetPasswordView.routeName),
    );
  }
}
