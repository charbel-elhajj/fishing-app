part of 'birth_date_bloc.dart';

class BirthDateEvent extends Equatable {
  const BirthDateEvent();

  @override
  List<Object> get props => [];
}

class BirthDateChanged extends BirthDateEvent {
  const BirthDateChanged(this.value);

  final DateTime? value;

  @override
  List<Object> get props => [];
}

class BirthDateSubmitted extends BirthDateEvent {}
