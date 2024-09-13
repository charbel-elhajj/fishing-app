import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/bottom_navigation_bar_container.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/loader.dart';
import 'package:click_and_fish/features/login/presentation/bloc/email_login_bloc.dart';
import 'package:click_and_fish/features/login/presentation/widgets/email_login_cta.dart';
import 'package:click_and_fish/features/login/presentation/widgets/email_login_form.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EmailLoginView extends StatelessWidget {
  EmailLoginView({super.key});

  final _formKey = GlobalKey<FormState>();
  final _emailController = TextEditingController();
  final _passwordController = TextEditingController();

  static const routeName = '/connection/email-login';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<EmailLoginBloc>(),
      child: Scaffold(
        appBar: AppBar(),
        body: BlocListener<EmailLoginBloc, EmailLoginState>(
          listener: (context, state) {
            if (state is EmailLoginSuccess) {
              Navigator.of(context).pushNamedAndRemoveUntil(BottomNavigationBarContainer.routeName, (_) => true);
            }
          },
          child: BlocBuilder<EmailLoginBloc, EmailLoginState>(
            builder: (context, state) {
              if (state is EmailLoginLoading) {
                return const Center(child: Loader());
              }
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      'email_login.title'.tr(context),
                      type: TextType.h1,
                    ),
                    const SizedBox(height: 16.0),
                    EmailLoginForm(
                      state: state,
                      formKey: _formKey,
                      emailController: _emailController,
                      passwordController: _passwordController,
                    ),
                    Expanded(child: Container()),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: EmailLoginCta(
                        formKey: _formKey,
                        emailController: _emailController,
                        passwordController: _passwordController,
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
