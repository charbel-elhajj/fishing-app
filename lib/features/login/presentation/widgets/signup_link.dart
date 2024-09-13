import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/hyper_link.dart';
import 'package:click_and_fish/features/signup/presentation/views/signup_method_selection_view.dart';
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
          callback: () => Navigator.of(context).pushReplacementNamed(SignupMethodSelectionView.routeName),
        ),
      ],
    );
  }
}
