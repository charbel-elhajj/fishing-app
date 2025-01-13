part of 'boat_length_input_bloc.dart';

class BoatLengthInputState extends Equatable {
  const BoatLengthInputState();

  @override
  List<Object> get props => [];
}

class BoatLengthInputInitial extends BoatLengthInputState {
  final BoatFormRequest request;

  BoatLengthInputInitial({required this.request});
}

class Loading extends BoatLengthInputState {}

class BoatLengthInputSuccess extends BoatLengthInputInitial {
  BoatLengthInputSuccess({required super.request});
}
