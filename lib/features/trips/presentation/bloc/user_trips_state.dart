part of 'user_trips_bloc.dart';

sealed class UserTripsState extends Equatable {
  const UserTripsState();

  @override
  List<Object> get props => [];
}

final class UserTripsLoading extends UserTripsState {}

final class UserTripsSuccess extends UserTripsState {
  final List<Trip> trips;

  UserTripsSuccess({required this.trips});
  List<Object> get props => [trips];
}

final class UserTripsFailure extends UserTripsState {}
