import 'package:fish_mate/core/utils/extensions.dart';
import 'package:fish_mate/core/widgets/hyper_link.dart';
import 'package:fish_mate/features/login/presentation/views/reset_password_view.dart';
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
