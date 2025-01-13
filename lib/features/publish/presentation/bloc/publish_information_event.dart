part of 'publish_information_bloc.dart';

class PublishInformationEvent extends Equatable {
  const PublishInformationEvent();

  @override
  List<Object> get props => [];
}

class TripReceived extends PublishInformationEvent {
  final TripRequest request;

  TripReceived(this.request);
}

class TripSubmitted extends PublishInformationEvent {}

class ConditionsChecked extends PublishInformationEvent {
  final bool value;

  ConditionsChecked(this.value);
}
