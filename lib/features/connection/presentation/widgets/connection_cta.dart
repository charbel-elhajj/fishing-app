import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/features/login/presentation/views/login_method_selection_view.dart';
import 'package:click_and_fish/features/signup/presentation/views/signup_method_selection_view.dart';
import 'package:flutter/material.dart';

class ConnectionCta extends StatelessWidget {
  const ConnectionCta({super.key});

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.only(left: 32.0, right: 32.0, bottom: 32.0),
      child: Column(
        children: [
          SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () => Navigator.of(context).pushNamed(SignupMethodSelectionView.routeName),
              child: Text('connection.signup_cta'.tr(context)),
            ),
          ),
          const SizedBox(height: 16.0),
          SizedBox(
            width: double.infinity,
            child: TextButton(
              onPressed: () => Navigator.of(context).pushNamed(LoginMethodSelectionView.routeName),
              child: Text('connection.login_cta'.tr(context)),
            ),
          ),
        ],
      ),
    );
  }
}
