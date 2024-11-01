import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/features/boats/presentation/bloc/boat_year_input_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BoatYearInputCta extends StatelessWidget {
  BoatYearInputCta({
    required this.formKey,
    required this.controller,
    super.key,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: () => BlocProvider.of<BoatYearInputBloc>(context).add(
          BoatYearSubmitted(
            formKey: formKey,
            year: controller.text,
          ),
        ),
        child: Text('boat_year_input.cta'.tr(context)),
      ),
    );
  }
}
