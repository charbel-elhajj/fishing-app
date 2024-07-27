part of 'phone_number_bloc.dart';

class PhoneNumberState extends Equatable {
  const PhoneNumberState();

  @override
  List<Object> get props => [];
}

class PhoneNumberFillingForm extends PhoneNumberState {
  final String dialCode;
  final String countryCode;

  PhoneNumberFillingForm({
    required this.dialCode,
    required this.countryCode,
  });

  @override
  List<Object> get props => [dialCode];

  PhoneNumberFillingForm copyWith({String? dialCode, String? countryCode}) {
    return PhoneNumberFillingForm(
      dialCode: dialCode ?? this.dialCode,
      countryCode: countryCode ?? this.countryCode,
    );
  }
}

class PhoneNumberLoading extends PhoneNumberState {}

class PhoneNumberSuccess extends PhoneNumberFillingForm {
  PhoneNumberSuccess({required super.dialCode, required super.countryCode});
}

class PhoneNumberFailure extends PhoneNumberFillingForm {
  final String? error;

  PhoneNumberFailure({
    required super.dialCode,
    required super.countryCode,
    this.error,
  });

  @override
  PhoneNumberFailure copyWith({
    String? dialCode,
    String? countryCode,
  }) {
    return PhoneNumberFailure(
      dialCode: dialCode ?? this.dialCode,
      countryCode: countryCode ?? this.countryCode,
      error: this.error,
    );
  }

  @override
  List<Object> get props => [error ?? '', dialCode];
}
