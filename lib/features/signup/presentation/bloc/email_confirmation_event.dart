part of 'email_confirmation_bloc.dart';

class EmailConfirmationEvent extends Equatable {
  const EmailConfirmationEvent();

  @override
  List<Object> get props => [];
}

class PageLoaded extends EmailConfirmationEvent {}

class ButtonPushed extends EmailConfirmationEvent {}

class ResendEmailPushed extends EmailConfirmationEvent {}
