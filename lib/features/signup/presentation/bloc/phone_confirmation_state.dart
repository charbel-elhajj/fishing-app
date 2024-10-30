part of 'phone_confirmation_bloc.dart';

class PhoneConfirmationState extends Equatable {
  const PhoneConfirmationState();

  @override
  List<Object> get props => [];
}

class PhoneConfirmationFillingForm extends PhoneConfirmationState {
  PhoneConfirmationFillingForm({
    required this.dialCode,
    required this.phone,
    this.canSendSms = true,
    this.smsError = false,
  });

  final String dialCode;
  final String phone;
  final bool canSendSms;
  final bool smsError;

  PhoneConfirmationFillingForm copyWith({
    String? dialCode,
    String? phone,
    bool? isSendingSms,
    bool? canSendSms,
    bool? smsError,
  }) {
    return PhoneConfirmationFillingForm(
      dialCode: dialCode ?? this.dialCode,
      phone: phone ?? this.phone,
      canSendSms: canSendSms ?? this.canSendSms,
      smsError: smsError ?? this.smsError,
    );
  }

  @override
  List<Object> get props => [dialCode, phone, canSendSms, smsError];

  String get fullNumber => '+$dialCode$phone';
}

class PhoneConfirmationLoading extends PhoneConfirmationState {}

class PhoneConfirmationSuccess extends PhoneConfirmationFillingForm {
  PhoneConfirmationSuccess({required super.dialCode, required super.phone});
}

class PhoneConfirmationFailure extends PhoneConfirmationFillingForm {
  final String? error;

  PhoneConfirmationFailure({
    required super.dialCode,
    required super.phone,
    super.canSendSms = false,
    super.smsError = false,
    this.error,
  });

  PhoneConfirmationFailure copyWith({
    String? dialCode,
    String? phone,
    bool? isSendingSms,
    bool? canSendSms,
    bool? smsError,
    String? error,
  }) {
    return PhoneConfirmationFailure(
      dialCode: dialCode ?? this.dialCode,
      phone: phone ?? this.phone,
      canSendSms: canSendSms ?? this.canSendSms,
      smsError: smsError ?? this.smsError,
      error: error ?? this.error,
    );
  }

  @override
  List<Object> get props => [error ?? '', phone, dialCode, canSendSms, smsError];
}
