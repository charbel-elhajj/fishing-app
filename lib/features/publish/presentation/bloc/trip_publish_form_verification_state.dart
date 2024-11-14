part of 'trip_publish_form_verification_bloc.dart';

class TripPublishFormVerificationState extends Equatable {
  const TripPublishFormVerificationState();

  @override
  List<Object> get props => [];
}

class Loading extends TripPublishFormVerificationState {}

class FormCompletionFailure extends TripPublishFormVerificationState {}

class FormCompletionSuccess extends TripPublishFormVerificationState {}
