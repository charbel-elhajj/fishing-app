part of 'phone_number_bloc.dart';

class PhoneNumberEvent extends Equatable {
  const PhoneNumberEvent();

  @override
  List<Object> get props => [];
}

class FormSubmitted extends PhoneNumberEvent {
  final GlobalKey<FormState> formKey;
  final String phone;

  FormSubmitted(this.formKey, this.phone);
}

class CountryCodeChanged extends PhoneNumberEvent {
  final String dialCode;
  final String countryCode;

  CountryCodeChanged(this.dialCode, this.countryCode);
}
