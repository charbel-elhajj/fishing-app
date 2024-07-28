import 'package:fish_mate/core/utils/extensions.dart';
import 'package:fish_mate/core/widgets/custom_text.dart';
import 'package:fish_mate/core/widgets/loader.dart';
import 'package:fish_mate/features/signup/presentation/bloc/phone_confirmation_bloc.dart';
import 'package:fish_mate/features/signup/presentation/views/password_creation_view.dart';
import 'package:fish_mate/features/signup/presentation/widgets/phone_confirmation_cta.dart';
import 'package:fish_mate/features/signup/presentation/widgets/phone_confirmation_form.dart';
import 'package:fish_mate/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PhoneConfirmationView extends StatelessWidget {
  PhoneConfirmationView({super.key});

  final _formKey = GlobalKey<FormState>();
  final _confirmationCodeController = TextEditingController();

  static const routeName = '/connection/phone-number-confirmation';

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as List;
    final phone = args[0] as String;

    return BlocProvider(
      create: (context) => getIt<PhoneConfirmationBloc>()..add(PageLoaded(phone)),
      child: Scaffold(
        appBar: AppBar(),
        body: BlocListener<PhoneConfirmationBloc, PhoneConfirmationState>(
          listener: (context, state) {
            if (state is PhoneConfirmationSuccess) {
              Navigator.of(context).pushNamed(PasswordCreationView.routeName);
            }
          },
          child: BlocBuilder<PhoneConfirmationBloc, PhoneConfirmationState>(
            builder: (context, state) {
              if (state is PhoneConfirmationFillingForm) {
                return Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        'phone_confirmation.title'.tr(context),
                        type: TextType.h1,
                      ),
                      const SizedBox(height: 16.0),
                      CustomText(
                        'phone_confirmation.body_text'.tr(context, translationParams: {
                          'phone': state.phone,
                        }),
                        type: TextType.body,
                      ),
                      const SizedBox(height: 16.0),
                      PhoneConfirmationForm(
                        state: state,
                        formKey: _formKey,
                        codeController: _confirmationCodeController,
                      ),
                      Expanded(child: Container()),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 16.0),
                        child: PhoneConfirmationCta(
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
