part of 'name_input_bloc.dart';

class NameInputState extends Equatable {
  const NameInputState();

  @override
  List<Object> get props => [];
}

class NameInputFillingForm extends NameInputState {}

class NameInputSuccess extends NameInputFillingForm {}

class NameInputFailure extends NameInputFillingForm {
  final String? error;

  NameInputFailure({this.error});

  @override
  List<Object> get props => [error ?? ''];
}
