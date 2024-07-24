import 'package:fish_mate/core/utils/extensions.dart';
import 'package:fish_mate/core/widgets/custom_text.dart';
import 'package:fish_mate/core/widgets/hyper_link.dart';
import 'package:fish_mate/features/login/presentation/views/login_method_selection_view.dart';
import 'package:flutter/material.dart';

class LoginLink extends StatelessWidget {
  const LoginLink({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          'signup_method_selection.login_question'.tr(context),
          type: TextType.h3,
        ),
        HyperLink(
          'signup_method_selection.login_link'.tr(context),
          callback: () => Navigator.of(context).pushReplacementNamed(LoginMethodSelectionView.routeName),
        ),
      ],
    );
  }
}
