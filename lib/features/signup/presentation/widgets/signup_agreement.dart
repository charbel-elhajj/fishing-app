import 'package:click_and_fish/core/utils/constants.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_checkbox.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/linked_checkbox.dart';
import 'package:click_and_fish/features/signup/presentation/bloc/signup_method_selection_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SignupAgreement extends StatelessWidget {
  const SignupAgreement({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<SignupMethodSelectionBloc, SignupMethodSelectionState>(
      builder: (context, state) {
        return Column(
          children: [
            LinkedCheckbox(
              text: 'signup_method_selection.i_have_read_and_accept'.tr(context),
              linkText: 'signup_method_selection.conditions_of_use'.tr(context),
              url: cguUrl,
              isError: state is SignupMethodSelectionError ? !state.checkedConditions : false,
              onChanged: (value) => BlocProvider.of<SignupMethodSelectionBloc>(context).add(
                ConditionsAgreementToggled(value: value),
              ),
            ),
            LinkedCheckbox(
              text: 'signup_method_selection.i_have_read_and_accept'.tr(context),
              linkText: 'signup_method_selection.personal_data_processing'.tr(context),
              url: privacyPolicyUrl,
              isError: state is SignupMethodSelectionError ? !state.checkedPrivacyPolicy : false,
              onChanged: (value) => BlocProvider.of<SignupMethodSelectionBloc>(context).add(
                PrivacyPolicyToggled(value: value),
              ),
            ),
            CustomCheckbox(
              child: CustomText('signup_method_selection.news_letter_text'.tr(context)),
              onChanged: (value) => BlocProvider.of<SignupMethodSelectionBloc>(context).add(
                NewsletterToggled(value: value),
              ),
            ),
          ],
        );
      },
    );
  }
}
