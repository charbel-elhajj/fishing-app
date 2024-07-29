part of 'birth_date_bloc.dart';

class BirthDateState extends Equatable {
  const BirthDateState();

  @override
  List<Object> get props => [];
}

class BirthDateFillingForm extends BirthDateState {
  final DateTime? birthDate;

  BirthDateFillingForm({this.birthDate});

  BirthDateFillingForm copyWith({DateTime? birthDate}) {
    return BirthDateFillingForm(birthDate: birthDate ?? this.birthDate);
  }

  @override
  List<Object> get props => [birthDate ?? ''];
}

class BirthDateSuccess extends BirthDateFillingForm {
  BirthDateSuccess({super.birthDate});
}

class BirthDateFailure extends BirthDateFillingForm {
  final String error;

  BirthDateFailure({required this.error, super.birthDate});

  @override
  List<Object> get props => [error, birthDate ?? ''];
}
