part of 'identity_verification_bloc.dart';

class IdentityVerificationState extends Equatable {
  const IdentityVerificationState();

  @override
  List<Object> get props => [];
}

class IdentityVerificationInitial extends IdentityVerificationState {}

class SubmittingForm extends IdentityVerificationInitial {
  final String fullName;

  SubmittingForm({required this.fullName});
}
