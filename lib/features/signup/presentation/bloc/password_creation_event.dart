part of 'password_creation_bloc.dart';

class PasswordCreationEvent extends Equatable {
  const PasswordCreationEvent();

  @override
  List<Object> get props => [];
}

class PasswordCreationSubmitted extends PasswordCreationEvent {
  final GlobalKey<FormState> formKey;
  final String password;

  PasswordCreationSubmitted(this.formKey, this.password);
}
