import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/validators/mandatory_field_validator.dart';
import 'package:flutter/material.dart';
import 'package:intl_phone_field/country_picker_dialog.dart';
import 'package:intl_phone_field/intl_phone_field.dart';

class PhoneInput extends StatelessWidget {
  const PhoneInput({
    required this.labelText,
    required this.controller,
    this.initialCountryCode,
    this.languageCode,
    this.errorMessage,
    this.onCountryChanged,
    this.mandatoryFieldErrorMessage,
    super.key,
  });

  final String labelText;
  final String? initialCountryCode;
  final String? languageCode;
  final String? errorMessage;
  final String? mandatoryFieldErrorMessage;
  final TextEditingController controller;
  final Function(String dialCode, String countryCode)? onCountryChanged;

  @override
  Widget build(BuildContext context) {
    return IntlPhoneField(
      decoration: InputDecoration(
        labelText: labelText,
        errorText: errorMessage,
      ),
      controller: controller,
      initialCountryCode: initialCountryCode ?? 'FR',
      languageCode: languageCode ?? 'fr',
      onCountryChanged: (value) => onCountryChanged?.call(value.dialCode, value.code),
      invalidNumberMessage: 'phone_input.invalid_number'.tr(context),
      pickerDialogStyle: PickerDialogStyle(
          searchFieldInputDecoration: InputDecoration(
        labelText: 'phone_input.search_text'.tr(context),
      )),
      validator: mandatoryFieldErrorMessage != null
          ? (value) => mandatoryFieldValidator(value?.number, mandatoryFieldErrorMessage!)
          : null,
    );
  }
}
