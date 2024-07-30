import 'package:fish_mate/core/utils/extensions.dart';
import 'package:fish_mate/features/signup/presentation/bloc/name_input_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NameInputCta extends StatelessWidget {
  const NameInputCta({
    required this.formKey,
    required this.firstNameController,
    required this.lastNameController,
    super.key,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController firstNameController;
  final TextEditingController lastNameController;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: () {
          BlocProvider.of<NameInputBloc>(context).add(
            NameInputSubmitted(
              formKey,
              firstNameController.text,
              lastNameController.text,
            ),
          );
        },
        child: Text('name_input.cta'.tr(context)),
      ),
    );
  }
}
