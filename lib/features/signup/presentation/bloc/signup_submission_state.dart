part of 'signup_submission_bloc.dart';

class SignupSubmissionState extends Equatable {
  const SignupSubmissionState();

  @override
  List<Object> get props => [];
}

class SignupSubmissionLoading extends SignupSubmissionState {}

class SignupSubmissionFailure extends SignupSubmissionState {}

class SignupSubmissionSuccess extends SignupSubmissionState {}
