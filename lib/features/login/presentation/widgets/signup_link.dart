import 'package:fish_mate/core/utils/extensions.dart';
import 'package:fish_mate/core/widgets/custom_text.dart';
import 'package:fish_mate/core/widgets/hyper_link.dart';
import 'package:flutter/material.dart';

class SignupLink extends StatelessWidget {
  const SignupLink({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        CustomText(
          'login_method_selection.signup_question'.tr(context),
          type: TextType.h3,
        ),
        HyperLink(
          'login_method_selection.signup_link'.tr(context),
        ),
      ],
    );
  }
}
