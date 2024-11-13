part of 'trip_start_time_bloc.dart';

class TripStartTimeEvent extends Equatable {
  const TripStartTimeEvent();

  @override
  List<Object> get props => [];
}

class PageLoaded extends TripStartTimeEvent {
  final TripRequest request;
  final DateTime selectedDate;

  PageLoaded(this.request, this.selectedDate);
}

class TimeSelected extends TripStartTimeEvent {}

class TimeChanged extends TripStartTimeEvent {
  final int? hour;
  final int? minute;

  TimeChanged(this.hour, this.minute);
}
