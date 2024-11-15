import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class FeedbackSuccessView extends StatelessWidget {
  FeedbackSuccessView({super.key});

  static const routeName = '/publish/feedback-success';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Container(),
              CustomText(
                'feedback_success.title'.tr(context),
                type: TextType.h1,
              ),
              Container(),
              Container(),
              SizedBox(
                width: double.infinity,
                child: OutlinedButton(
                  onPressed: Navigator.of(context).pop,
                  child: Text('feedback_success.cta'.tr(context)),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
