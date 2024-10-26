part of 'email_confirmation_bloc.dart';

class EmailConfirmationState extends Equatable {
  const EmailConfirmationState();

  @override
  List<Object> get props => [];
}

class Loading extends EmailConfirmationState {}

class EmailConfirmationShowingForm extends EmailConfirmationState {
  final String? email;

  EmailConfirmationShowingForm({required this.email});
}
