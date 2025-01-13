import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/features/boats/presentation/bloc/motor_input_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MotorInputCta extends StatelessWidget {
  const MotorInputCta({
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
        onPressed: () => BlocProvider.of<MotorInputBloc>(context).add(
          MotorSubmitted(
            formKey: formKey,
            motor: controller.text,
          ),
        ),
        child: Text('boat_motor_input.cta'.tr(context)),
      ),
    );
  }
}
