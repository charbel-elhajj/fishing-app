part of 'boat_year_input_bloc.dart';

class BoatYearInputEvent extends Equatable {
  const BoatYearInputEvent();

  @override
  List<Object> get props => [];
}

class PageLoaded extends BoatYearInputEvent {
  final BoatFormRequest request;

  PageLoaded(this.request);
}

class BoatYearSubmitted extends BoatYearInputEvent {
  final GlobalKey<FormState> formKey;
  final String year;

  BoatYearSubmitted({required this.formKey, required this.year});
}
