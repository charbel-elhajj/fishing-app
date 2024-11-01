part of 'motor_input_bloc.dart';

class MotorInputState extends Equatable {
  const MotorInputState();

  @override
  List<Object> get props => [];
}

class MotorInputInitial extends MotorInputState {
  final BoatFormRequest request;

  MotorInputInitial({required this.request});
}

class Loading extends MotorInputState {}

class MotorInputSuccess extends MotorInputInitial {
  MotorInputSuccess({required super.request});
}
