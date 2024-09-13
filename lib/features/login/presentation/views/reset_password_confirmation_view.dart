import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/loader.dart';
import 'package:click_and_fish/features/login/domain/entities/reset_password_response.dart';
import 'package:click_and_fish/features/login/presentation/bloc/reset_password_confirmation_bloc.dart';
import 'package:click_and_fish/features/login/presentation/views/reset_password_validation_view.dart';
import 'package:click_and_fish/features/login/presentation/widgets/resend_code_link.dart';
import 'package:click_and_fish/features/login/presentation/widgets/reset_password_confirmation_cta.dart';
import 'package:click_and_fish/features/login/presentation/widgets/reset_password_confirmation_form.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class ResetPasswordConfirmationView extends StatelessWidget {
  ResetPasswordConfirmationView({super.key});

  final _formKey = GlobalKey<FormState>();
  final _confirmationCodeController = TextEditingController();

  static const routeName = '/connection/reset-password-confirmation';

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as List;
    final response = args[0] as ResetPasswordResponse;

    return BlocProvider(
      create: (context) => getIt<ResetPasswordConfirmationBloc>()..add(PageLoaded(response)),
      child: Scaffold(
        appBar: AppBar(),
        body: BlocListener<ResetPasswordConfirmationBloc, ResetPasswordConfirmationState>(
          listener: (context, state) {
            if (state is ResetPasswordConfirmationSuccess) {
              Navigator.of(context).pushReplacementNamed(
                ResetPasswordValidationView.routeName,
                arguments: [state.response],
              );
            }
          },
          child: BlocBuilder<ResetPasswordConfirmationBloc, ResetPasswordConfirmationState>(
            builder: (context, state) {
              if (state is ResetPasswordConfirmationFillingForm) {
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
                        'reset_password_confirmation.body_text'.tr(context, translationParams: {
                          'email': state.response.email.obfuscateEmail(),
                        }),
                        type: TextType.body,
                      ),
                      const SizedBox(height: 16.0),
                      ResetPasswordConfirmationForm(
                        state: state,
                        formKey: _formKey,
                        codeController: _confirmationCodeController,
                      ),
                      const SizedBox(height: 16.0),
                      const ResendCodeLink(),
                      Expanded(child: Container()),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 16.0),
                        child: ResetPasswordConfirmationCta(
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
