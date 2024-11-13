part of 'trip_start_time_bloc.dart';

class TripStartTimeState extends Equatable {
  const TripStartTimeState();

  @override
  List<Object> get props => [];
}

class TripStartTimeInitial extends TripStartTimeState {
  final int hour;
  final int minute;
  final DateTime selectedDate;
  final TripRequest request;

  TripStartTimeInitial({
    required this.hour,
    required this.minute,
    required this.selectedDate,
    required this.request,
  });

  TripStartTimeInitial copyWith({
    TripRequest? request,
    int? hour,
    int? minute,
  }) {
    return TripStartTimeInitial(
      hour: hour ?? this.hour,
      minute: minute ?? this.minute,
      request: request ?? this.request,
      selectedDate: selectedDate,
    );
  }

  @override
  List<Object> get props => [hour, minute];
}

class Loading extends TripStartTimeState {}

class TimeSelectionSuccess extends TripStartTimeInitial {
  TimeSelectionSuccess({
    required super.hour,
    required super.minute,
    required super.selectedDate,
    required super.request,
  });
}
