import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/loader.dart';
import 'package:click_and_fish/features/login/presentation/bloc/reset_password_bloc.dart';
import 'package:click_and_fish/features/login/presentation/views/reset_password_sent_view.dart';
import 'package:click_and_fish/features/login/presentation/widgets/reset_password_cta.dart';
import 'package:click_and_fish/features/login/presentation/widgets/reset_password_form.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ResetPasswordView extends StatelessWidget {
  ResetPasswordView({super.key});

  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  static const routeName = '/connection/reset-password';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<ResetPasswordBloc>(),
      child: Scaffold(
        appBar: AppBar(),
        body: BlocListener<ResetPasswordBloc, ResetPasswordState>(
          listener: (context, state) {
            if (state is ResetPasswordSuccess) {
              Navigator.of(context).pushNamed(
                ResetPasswordSentView.routeName,
                arguments: [state.resetPasswordResponse],
              );
            }
          },
          child: BlocBuilder<ResetPasswordBloc, ResetPasswordState>(
            builder: (context, state) {
              if (state is ResetPasswordLoading) {
                return const Center(child: Loader());
              }
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      'reset_password.title'.tr(context),
                      type: TextType.h1,
                    ),
                    const SizedBox(height: 16.0),
                    ResetPasswordForm(
                      state: state,
                      formKey: _formKey,
                      emailController: _emailController,
                    ),
                    Expanded(child: Container()),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: ResetPasswordCta(
                        formKey: _formKey,
                        emailController: _emailController,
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
