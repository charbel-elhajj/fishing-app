part of 'boat_length_input_bloc.dart';

class BoatLengthInputEvent extends Equatable {
  const BoatLengthInputEvent();

  @override
  List<Object> get props => [];
}

class PageLoaded extends BoatLengthInputEvent {
  final BoatFormRequest request;

  PageLoaded(this.request);
}

class BoatLengthSubmitted extends BoatLengthInputEvent {
  final GlobalKey<FormState> formKey;
  final String length;

  BoatLengthSubmitted({required this.formKey, required this.length});
}
