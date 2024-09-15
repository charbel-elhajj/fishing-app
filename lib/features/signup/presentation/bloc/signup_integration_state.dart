part of 'signup_integration_bloc.dart';

class SignupIntegrationState extends Equatable {
  const SignupIntegrationState();

  @override
  List<Object> get props => [];
}

final class SignupIntegrationInitial extends SignupIntegrationState {}

final class SignupIntegrationUserRetrievalSuccess extends SignupIntegrationState {}

final class SignupIntegrationUserRetrievalFailure extends SignupIntegrationState {}
