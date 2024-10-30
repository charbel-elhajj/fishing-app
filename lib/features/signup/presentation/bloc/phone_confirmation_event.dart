part of 'phone_confirmation_bloc.dart';

class PhoneConfirmationEvent extends Equatable {
  const PhoneConfirmationEvent();

  @override
  List<Object> get props => [];
}

class PhoneConfirmationSent extends PhoneConfirmationEvent {
  final GlobalKey<FormState> formKey;
  final String code;

  const PhoneConfirmationSent(
    this.formKey,
    this.code,
  );

  @override
  List<Object> get props => [code];
}

class PageLoaded extends PhoneConfirmationEvent {
  final String dialCode;
  final String phone;

  const PageLoaded(this.dialCode, this.phone);

  @override
  List<Object> get props => [phone];
}

class ResendLinkPushed extends PhoneConfirmationEvent {}
