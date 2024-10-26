import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/bottom_navigation_bar_container.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class AwarenessMessage extends StatelessWidget {
  const AwarenessMessage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenWidth = MediaQuery.of(context).size.width;
    final imageWidth = screenWidth * 3 / 4;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const SizedBox(height: 32.0),
        Center(
          child: Image.asset(
            'assets/images/png/phishing-awareness.png',
            width: imageWidth,
            fit: BoxFit.cover,
          ),
        ),
        const SizedBox(height: 32.0),
        CustomText(
          'signup_submission.title'.tr(context),
          type: TextType.h1,
        ),
        const SizedBox(height: 16.0),
        CustomText('signup_submission.body.text_1'.tr(context)),
        CustomText('signup_submission.body.text_2'.tr(context)),
        CustomText('signup_submission.body.text_3'.tr(context)),
        Expanded(child: Container()),
        SizedBox(
          width: double.infinity,
          child: OutlinedButton(
            onPressed: () {
              Navigator.pushNamedAndRemoveUntil(context, BottomNavigationBarContainer.routeName, (_) => false);
            },
            child: Text('signup_submission.cta'.tr(context)),
          ),
        ),
      ],
    );
  }
}
