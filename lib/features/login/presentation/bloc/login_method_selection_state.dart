part of 'login_method_selection_bloc.dart';

class LoginMethodSelectionState extends Equatable {
  const LoginMethodSelectionState();

  @override
  List<Object> get props => [];
}

class LoginMethodSelectionSubmittingChoice extends LoginMethodSelectionState {}

class LoginMethodSelectionError extends LoginMethodSelectionSubmittingChoice {}

class EmailSelectionValid extends LoginMethodSelectionSubmittingChoice {}

class LoginMethodSelectionLoading extends LoginMethodSelectionState {}
