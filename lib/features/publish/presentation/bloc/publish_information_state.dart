part of 'publish_information_bloc.dart';

class PublishInformationState extends Equatable {
  const PublishInformationState();

  @override
  List<Object> get props => [];
}

class PublishInformationInitial extends PublishInformationState {}

class Loading extends PublishInformationState {}

class PublishSuccess extends PublishInformationState {
  final String tripId;

  PublishSuccess({required this.tripId});
}

class PublishFailure extends PublishInformationState {}

class TripSubmittable extends PublishInformationState {
  final TripRequest request;
  final bool conditionsAccepted;
  final bool hasError;

  TripSubmittable({
    required this.request,
    required this.conditionsAccepted,
    this.hasError = false,
  });

  @override
  List<Object> get props => [conditionsAccepted, hasError];
}
