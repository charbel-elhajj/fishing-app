part of 'name_input_bloc.dart';

class NameInputEvent extends Equatable {
  const NameInputEvent();

  @override
  List<Object> get props => [];
}

class NameInputSubmitted extends NameInputEvent {
  final GlobalKey<FormState> formKey;
  final String firstName;
  final String lastName;

  NameInputSubmitted(this.formKey, this.firstName, this.lastName);
}
