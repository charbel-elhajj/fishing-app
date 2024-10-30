import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/phone_input.dart';
import 'package:click_and_fish/features/signup/presentation/bloc/phone_number_bloc.dart';
import 'package:click_and_fish/features/signup/presentation/views/name_input_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PhoneNumberForm extends StatelessWidget {
  const PhoneNumberForm({
    required this.state,
    required this.formKey,
    required this.phoneController,
    required this.isMandatory,
    super.key,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController phoneController;
  final PhoneNumberState state;
  final bool isMandatory;

  @override
  Widget build(BuildContext context) {
    final errorKey = state is PhoneNumberFailure ? (state as PhoneNumberFailure).error : null;
    final errorMessage = errorKey != null ? 'phone_number.error.$errorKey'.tr(context) : null;

    return Form(
      key: formKey,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          PhoneInput(
            controller: phoneController,
            labelText: 'phone_number.phone_placeholder'.tr(context),
            errorMessage: errorMessage,
            initialCountryCode: (state as PhoneNumberFillingForm).countryCode,
            mandatoryFieldErrorMessage: 'phone_number.error.required_field'.tr(context),
            onCountryChanged: (dialCode, countryCode) => BlocProvider.of<PhoneNumberBloc>(context).add(
              CountryCodeChanged(dialCode, countryCode),
            ),
          ),
          if (!isMandatory)
            ListTile(
              contentPadding: EdgeInsets.symmetric(horizontal: 0, vertical: 0),
              title: CustomText(
                'phone_number.later'.tr(context),
                copyWith: TextStyle(color: primaryColor, fontWeight: FontWeight.bold),
              ),
              trailing: Icon(
                Icons.arrow_forward_ios,
                color: primaryColor,
              ),
              onTap: () => Navigator.of(context).pushNamed(NameInputView.routeName),
            ),
        ],
      ),
    );
  }
}
