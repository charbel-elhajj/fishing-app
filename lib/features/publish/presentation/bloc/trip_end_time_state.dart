part of 'trip_end_time_bloc.dart';

class TripEndTimeState extends Equatable {
  const TripEndTimeState();

  @override
  List<Object> get props => [];
}

class TripEndTimeInitial extends TripEndTimeState {
  final int hour;
  final int minute;
  final DateTime selectedDate;
  final TripRequest request;

  TripEndTimeInitial({
    required this.hour,
    required this.minute,
    required this.selectedDate,
    required this.request,
  });

  TripEndTimeInitial copyWith({
    TripRequest? request,
    int? hour,
    int? minute,
  }) {
    return TripEndTimeInitial(
      hour: hour ?? this.hour,
      minute: minute ?? this.minute,
      request: request ?? this.request,
      selectedDate: selectedDate,
    );
  }

  @override
  List<Object> get props => [hour, minute];
}

class Loading extends TripEndTimeState {}

class TimeSelectionSuccess extends TripEndTimeState {
  final TripRequest request;

  TimeSelectionSuccess({required this.request});
}

class TimeSelectionError extends TripEndTimeState {}
