part of 'phone_confirmation_bloc.dart';

class PhoneConfirmationState extends Equatable {
  const PhoneConfirmationState();

  @override
  List<Object> get props => [];
}

class PhoneConfirmationFillingForm extends PhoneConfirmationState {
  PhoneConfirmationFillingForm({
    required this.phone,
  });
  final String phone;

  @override
  List<Object> get props => [phone];
}

class PhoneConfirmationLoading extends PhoneConfirmationState {}

class PhoneConfirmationSuccess extends PhoneConfirmationFillingForm {
  PhoneConfirmationSuccess({required super.phone});
}

class PhoneConfirmationFailure extends PhoneConfirmationFillingForm {
  final String? error;

  PhoneConfirmationFailure({
    required super.phone,
    this.error,
  });

  @override
  List<Object> get props => [error ?? '', phone];
}
