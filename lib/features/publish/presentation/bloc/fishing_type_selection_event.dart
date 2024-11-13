part of 'fishing_type_selection_bloc.dart';

class FishingTypeSelectionEvent extends Equatable {
  const FishingTypeSelectionEvent();

  @override
  List<Object> get props => [];
}

class PageLoaded extends FishingTypeSelectionEvent {
  final TripRequest request;

  PageLoaded(this.request);
}

class TypeValueChanged extends FishingTypeSelectionEvent {
  final TripType tripType;
  final bool value;

  TypeValueChanged(this.tripType, this.value);
}

class SubmitChoice extends FishingTypeSelectionEvent {}
