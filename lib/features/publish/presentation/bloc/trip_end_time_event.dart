part of 'trip_end_time_bloc.dart';

class TripEndTimeEvent extends Equatable {
  const TripEndTimeEvent();

  @override
  List<Object> get props => [];
}

class PageLoaded extends TripEndTimeEvent {
  final TripRequest request;
  final DateTime selectedDate;
  final int startHour;
  final int startMinute;

  PageLoaded(this.request, this.selectedDate, this.startHour, this.startMinute);
}

class TimeSelected extends TripEndTimeEvent {}

class TimeChanged extends TripEndTimeEvent {
  final int? hour;
  final int? minute;

  TimeChanged(this.hour, this.minute);
}
