part of 'boat_year_input_bloc.dart';

class BoatYearInputState extends Equatable {
  const BoatYearInputState();

  @override
  List<Object> get props => [];
}

class BoatYearInputInitial extends BoatYearInputState {
  final BoatFormRequest request;

  BoatYearInputInitial({required this.request});
}

class Loading extends BoatYearInputState {}

class BoatYearInputSuccess extends BoatYearInputInitial {
  BoatYearInputSuccess({required super.request});
}
