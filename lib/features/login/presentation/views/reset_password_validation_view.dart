import 'package:fish_mate/core/utils/extensions.dart';
import 'package:fish_mate/core/widgets/bottom_navigation_bar_container.dart';
import 'package:fish_mate/core/widgets/custom_text.dart';
import 'package:fish_mate/core/widgets/loader.dart';
import 'package:fish_mate/features/login/presentation/bloc/reset_password_validation_bloc.dart';
import 'package:fish_mate/features/login/presentation/widgets/reset_password_validation_cta.dart';
import 'package:fish_mate/features/login/presentation/widgets/reset_password_validation_form.dart';
import 'package:fish_mate/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ResetPasswordValidationView extends StatelessWidget {
  ResetPasswordValidationView({super.key});

  final _formKey = GlobalKey<FormState>();
  final _passwordController = TextEditingController();
  final _passwordConfirmationController = TextEditingController();

  static const routeName = '/connection/reset-password-validation';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<ResetPasswordValidationBloc>(),
      child: Scaffold(
        appBar: AppBar(),
        body: BlocListener<ResetPasswordValidationBloc, ResetPasswordValidationState>(
          listener: (context, state) {
            if (state is ResetPasswordValidationSuccess) {
              Navigator.of(context).pushReplacementNamed(BottomNavigationBarContainer.routeName);
            }
          },
          child: BlocBuilder<ResetPasswordValidationBloc, ResetPasswordValidationState>(
            builder: (context, state) {
              if (state is ResetPasswordValidationLoading) {
                return const Center(child: Loader());
              }
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      'reset_password_confirmation.title'.tr(context),
                      type: TextType.h1,
                    ),
                    const SizedBox(height: 16.0),
                    CustomText(
                      'reset_password_confirmation.body_text'.tr(context),
                    ),
                    const SizedBox(height: 16.0),
                    ResetPasswordValidationForm(
                      state: state,
                      formKey: _formKey,
                      passwordController: _passwordController,
                      passwordConfirmationController: _passwordConfirmationController,
                    ),
                    Expanded(child: Container()),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: ResetPasswordValidationCta(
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
