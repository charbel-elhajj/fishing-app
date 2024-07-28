part of 'password_creation_bloc.dart';

class PasswordCreationState extends Equatable {
  const PasswordCreationState();

  @override
  List<Object> get props => [];
}

class PasswordCreationFillingForm extends PasswordCreationState {}

class PasswordCreationSuccess extends PasswordCreationFillingForm {}

class PasswordCreationFailure extends PasswordCreationFillingForm {
  final String? error;

  PasswordCreationFailure({this.error});

  @override
  List<Object> get props => [error ?? ''];
}
