part of 'trip_publish_form_verification_bloc.dart';

class TripPublishFormVerificationEvent extends Equatable {
  const TripPublishFormVerificationEvent();

  @override
  List<Object> get props => [];
}

class PageLoaded extends TripPublishFormVerificationEvent {
  final TripRequest request;

  PageLoaded(this.request);
}
