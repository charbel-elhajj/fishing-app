import 'package:fish_mate/core/style/colors.dart';
import 'package:fish_mate/core/utils/extensions.dart';
import 'package:fish_mate/core/validators/email_validator.dart';
import 'package:fish_mate/core/widgets/custom_checkbox.dart';
import 'package:fish_mate/core/widgets/custom_text.dart';
import 'package:fish_mate/core/widgets/email_input.dart';
import 'package:fish_mate/features/signup/presentation/bloc/email_signup_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EmailSignupForm extends StatelessWidget {
  const EmailSignupForm({
    required this.state,
    required this.formKey,
    required this.emailController,
    super.key,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController emailController;
  final EmailSignupState state;

  @override
  Widget build(BuildContext context) {
    final errorKey = state is EmailSignupFailure ? (state as EmailSignupFailure).error : null;
    final errorMessage = errorKey != null ? 'email_signup.error.$errorKey'.tr(context) : null;

    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          EmailInput(
            controller: emailController,
            labelText: 'email_signup.email_placeholder'.tr(context),
            errorMessage: errorMessage,
            validator: (value) => emailValidator(value, 'email_signup.error.validator'.tr(context)),
          ),
          const SizedBox(height: 28.0),
          CustomCheckbox(
            child: CustomText('email_signup.news_letter_text'.tr(context)),
            onChanged: (value) => BlocProvider.of<EmailSignupBloc>(context).add(
              NewsletterToggled(value: value),
            ),
          ),
          const SizedBox(height: 28.0),
          CustomText(
            'email_signup.disclaimer_text'.tr(context),
            copyWith: TextStyle(color: greyTextColor),
          ),
        ],
      ),
    );
  }
}
