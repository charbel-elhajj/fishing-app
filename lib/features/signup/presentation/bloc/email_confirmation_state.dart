part of 'email_confirmation_bloc.dart';

class EmailConfirmationState extends Equatable {
  const EmailConfirmationState();

  @override
  List<Object> get props => [];
}

class Loading extends EmailConfirmationState {}

class EmailConfirmed extends EmailConfirmationState {}

class EmailConfirmationShowingForm extends EmailConfirmationState {
  final String? email;
  final bool hasError;
  final bool alreadySent;

  EmailConfirmationShowingForm({
    required this.email,
    this.hasError = false,
    this.alreadySent = false,
  });
  EmailConfirmationShowingForm copyWith({
    String? email,
    bool? hasError,
    bool? alreadySent,
  }) {
    return EmailConfirmationShowingForm(
      email: email ?? this.email,
      hasError: hasError ?? this.hasError,
      alreadySent: alreadySent ?? this.alreadySent,
    );
  }

  @override
  List<Object> get props => [email ?? '', hasError, alreadySent];
}
