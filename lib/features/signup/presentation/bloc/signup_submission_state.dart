part of 'signup_submission_bloc.dart';

sealed class SignupSubmissionState extends Equatable {
  const SignupSubmissionState();

  @override
  List<Object> get props => [];
}

final class SignupSubmissionInitial extends SignupSubmissionState {}
