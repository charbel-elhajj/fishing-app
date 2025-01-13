part of 'identity_verification_bloc.dart';

class IdentityVerificationEvent extends Equatable {
  const IdentityVerificationEvent();

  @override
  List<Object> get props => [];
}

class SubmitButtonPressed extends IdentityVerificationEvent {
  final GlobalKey<FormState> formKey;
  final String firstName;
  final String lastName;

  SubmitButtonPressed(this.formKey, this.firstName, this.lastName);
}
