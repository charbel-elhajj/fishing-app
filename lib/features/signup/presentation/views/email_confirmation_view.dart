import 'package:fish_mate/core/utils/extensions.dart';
import 'package:fish_mate/core/widgets/custom_text.dart';
import 'package:fish_mate/core/widgets/loader.dart';
import 'package:fish_mate/features/signup/presentation/bloc/email_confirmation_bloc.dart';
import 'package:fish_mate/features/signup/presentation/views/phone_number_view.dart';
import 'package:fish_mate/features/signup/presentation/widgets/email_confirmation_cta.dart';
import 'package:fish_mate/features/signup/presentation/widgets/email_confirmation_form.dart';
import 'package:fish_mate/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EmailConfirmationView extends StatelessWidget {
  EmailConfirmationView({super.key});

  final _formKey = GlobalKey<FormState>();
  final _confirmationCodeController = TextEditingController();

  static const routeName = '/connection/email-signup-confirmation';

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as List;
    final email = args[0] as String;

    return BlocProvider(
      create: (context) => getIt<EmailConfirmationBloc>()..add(PageLoaded(email)),
      child: Scaffold(
        appBar: AppBar(),
        body: BlocListener<EmailConfirmationBloc, EmailConfirmationState>(
          listener: (context, state) {
            if (state is EmailConfirmationSuccess) {
              Navigator.of(context).pushNamed(PhoneNumberView.routeName);
            }
          },
          child: BlocBuilder<EmailConfirmationBloc, EmailConfirmationState>(
            builder: (context, state) {
              if (state is EmailConfirmationFillingForm) {
                return Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        'email_confirmation.title'.tr(context),
                        type: TextType.h1,
                      ),
                      const SizedBox(height: 16.0),
                      CustomText(
                        'email_confirmation.body_text'.tr(context, translationParams: {
                          'email': state.email.obfuscateEmail(),
                        }),
                        type: TextType.body,
                      ),
                      const SizedBox(height: 16.0),
                      EmailConfirmationForm(
                        state: state,
                        formKey: _formKey,
                        codeController: _confirmationCodeController,
                      ),
                      Expanded(child: Container()),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 16.0),
                        child: EmailConfirmationCta(
                          formKey: _formKey,
                          codeController: _confirmationCodeController,
                        ),
                      ),
                    ],
                  ),
                );
              }
              return const Center(child: Loader());
            },
          ),
        ),
      ),
    );
  }
}
