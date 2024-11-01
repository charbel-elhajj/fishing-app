part of 'motor_input_bloc.dart';

class MotorInputEvent extends Equatable {
  const MotorInputEvent();

  @override
  List<Object> get props => [];
}

class PageLoaded extends MotorInputEvent {
  final BoatFormRequest request;

  PageLoaded(this.request);
}

class MotorSubmitted extends MotorInputEvent {
  final GlobalKey<FormState> formKey;
  final String motor;

  MotorSubmitted({required this.formKey, required this.motor});
}
