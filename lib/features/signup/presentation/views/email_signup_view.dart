import 'package:fish_mate/core/utils/extensions.dart';
import 'package:fish_mate/core/widgets/custom_text.dart';
import 'package:fish_mate/core/widgets/loader.dart';
import 'package:fish_mate/features/signup/presentation/bloc/email_signup_bloc.dart';
import 'package:fish_mate/features/signup/presentation/views/email_confirmation_view.dart';
import 'package:fish_mate/features/signup/presentation/widgets/email_signup_cta.dart';
import 'package:fish_mate/features/signup/presentation/widgets/email_signup_form.dart';
import 'package:fish_mate/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EmailSignupView extends StatelessWidget {
  EmailSignupView({super.key});

  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();

  static const routeName = '/connection/email-signup';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<EmailSignupBloc>(),
      child: Scaffold(
        appBar: AppBar(),
        body: BlocListener<EmailSignupBloc, EmailSignupState>(
          listener: (context, state) {
            if (state is EmailSignupSuccess) {
              Navigator.of(context).pushNamed(
                EmailConfirmationView.routeName,
                arguments: [_emailController.text],
              );
            }
          },
          child: BlocBuilder<EmailSignupBloc, EmailSignupState>(
            builder: (context, state) {
              if (state is EmailSignupLoading) {
                return const Center(child: Loader());
              }
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      'email_signup.title'.tr(context),
                      type: TextType.h1,
                    ),
                    const SizedBox(height: 16.0),
                    EmailSignupForm(
                      state: state,
                      formKey: _formKey,
                      emailController: _emailController,
                    ),
                    Expanded(child: Container()),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: EmailSignupCta(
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
