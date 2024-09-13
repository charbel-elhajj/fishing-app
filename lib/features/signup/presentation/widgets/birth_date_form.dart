import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_date_picker.dart';
import 'package:click_and_fish/features/signup/presentation/bloc/birth_date_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BirthDateForm extends StatelessWidget {
  const BirthDateForm({
    required this.state,
    super.key,
  });

  final BirthDateState state;

  @override
  Widget build(BuildContext context) {
    final errorKey = state is BirthDateFailure ? (state as BirthDateFailure).error : null;
    final errorMessage = errorKey != null ? 'birth_date.error.$errorKey'.tr(context) : null;

    return Form(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          CustomDatePicker(
            onDateSelected: (value) => BlocProvider.of<BirthDateBloc>(context).add(BirthDateChanged(value)),
            errorMessage: errorMessage,
            maxDate: DateTime.now().copyWith(year: DateTime.now().year - 18),
          )
        ],
      ),
    );
  }
}
