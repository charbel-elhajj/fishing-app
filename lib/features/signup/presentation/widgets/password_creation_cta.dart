import 'package:fish_mate/core/utils/extensions.dart';
import 'package:fish_mate/features/signup/presentation/bloc/password_creation_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PasswordCreationCta extends StatelessWidget {
  const PasswordCreationCta({
    required this.formKey,
    required this.passwordController,
    required this.passwordconfirmationController,
    super.key,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController passwordController;
  final TextEditingController passwordconfirmationController;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: () {
          BlocProvider.of<PasswordCreationBloc>(context).add(
            PasswordCreationSubmitted(
              formKey,
              passwordController.text,
            ),
          );
        },
        child: Text('password_creation.cta'.tr(context)),
      ),
    );
  }
}
