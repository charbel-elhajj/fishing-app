import 'package:fish_mate/core/utils/extensions.dart';
import 'package:fish_mate/core/widgets/custom_text.dart';
import 'package:fish_mate/features/login/presentation/widgets/login_options_cta.dart';
import 'package:fish_mate/features/login/presentation/widgets/signup_link.dart';
import 'package:flutter/material.dart';

class LoginMethodSelectionView extends StatelessWidget {
  const LoginMethodSelectionView({super.key});

  static const routeName = '/login/method-selection';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              'login_method_selection.title'.tr(context),
              type: TextType.h1,
            ),
            const LoginOptionsCta(),
            const SignupLink(),
            Container(),
            Container(),
          ],
        ),
      ),
    );
  }
}
