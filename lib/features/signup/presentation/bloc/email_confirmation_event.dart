part of 'email_confirmation_bloc.dart';

class EmailConfirmationEvent extends Equatable {
  const EmailConfirmationEvent();

  @override
  List<Object> get props => [];
}

class EmailConfirmationSent extends EmailConfirmationEvent {
  final GlobalKey<FormState> formKey;
  final String code;

  const EmailConfirmationSent(
    this.formKey,
    this.code,
  );

  @override
  List<Object> get props => [code];
}

class PageLoaded extends EmailConfirmationEvent {
  final String email;

  const PageLoaded(this.email);

  @override
  List<Object> get props => [email];
}
