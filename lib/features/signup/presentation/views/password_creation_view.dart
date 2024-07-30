import 'package:fish_mate/core/utils/extensions.dart';
import 'package:fish_mate/core/widgets/custom_text.dart';
import 'package:fish_mate/features/signup/presentation/bloc/password_creation_bloc.dart';
import 'package:fish_mate/features/signup/presentation/views/name_input_view.dart';
import 'package:fish_mate/features/signup/presentation/widgets/password_creation_cta.dart';
import 'package:fish_mate/features/signup/presentation/widgets/password_creation_form.dart';
import 'package:fish_mate/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PasswordCreationView extends StatelessWidget {
  PasswordCreationView({super.key});

  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  final _passwordConfirmationController = TextEditingController();

  static const routeName = '/connection/password-creation';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<PasswordCreationBloc>(),
      child: Scaffold(
        appBar: AppBar(),
        body: BlocListener<PasswordCreationBloc, PasswordCreationState>(
          listener: (context, state) {
            if (state is PasswordCreationSuccess) {
              Navigator.of(context).pushNamed(NameInputView.routeName);
            }
          },
          child: BlocBuilder<PasswordCreationBloc, PasswordCreationState>(
            builder: (context, state) {
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      'password_creation.title'.tr(context),
                      type: TextType.h1,
                    ),
                    const SizedBox(height: 16.0),
                    CustomText(
                      'password_creation.body_text'.tr(context),
                    ),
                    const SizedBox(height: 16.0),
                    PasswordCreationForm(
                      state: state,
                      formKey: _formKey,
                      passwordController: _passwordController,
                      passwordConfirmationController: _passwordConfirmationController,
                    ),
                    Expanded(child: Container()),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: PasswordCreationCta(
                        formKey: _formKey,
                        passwordController: _passwordController,
                        passwordconfirmationController: _passwordConfirmationController,
                      ),
                    ),
                  ],
                ),
              );
            },
          ),
        ),
      ),
    );
  }
}
