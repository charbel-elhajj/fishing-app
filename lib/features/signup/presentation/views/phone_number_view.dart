import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/utils/navigation_enums.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/loader.dart';
import 'package:click_and_fish/features/signup/presentation/bloc/phone_number_bloc.dart';
import 'package:click_and_fish/features/signup/presentation/views/phone_confirmation_view.dart';
import 'package:click_and_fish/features/signup/presentation/widgets/phone_number_cta.dart';
import 'package:click_and_fish/features/signup/presentation/widgets/phone_number_form.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PhoneNumberView extends StatelessWidget {
  PhoneNumberView({super.key});

  final _formKey = GlobalKey<FormState>();
  final _phoneController = TextEditingController();

  static const routeName = '/connection/phone-number';

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as List?;
    final source = args?[0] as PhoneNumberInputSource? ?? PhoneNumberInputSource.signup;

    return BlocProvider(
      create: (context) => getIt<PhoneNumberBloc>(),
      child: Scaffold(
        appBar: AppBar(),
        body: BlocListener<PhoneNumberBloc, PhoneNumberState>(
          listener: (context, state) {
            if (state is PhoneNumberSuccess) {
              Navigator.of(context).pushNamed(
                PhoneConfirmationView.routeName,
                arguments: [state.dialCode, _phoneController.text, source],
              );
            }
          },
          child: BlocBuilder<PhoneNumberBloc, PhoneNumberState>(
            builder: (context, state) {
              if (state is PhoneNumberLoading) {
                return const Center(child: Loader());
              }
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      'phone_number.title'.tr(context),
                      type: TextType.h1,
                    ),
                    const SizedBox(height: 16.0),
                    PhoneNumberForm(
                      state: state,
                      formKey: _formKey,
                      phoneController: _phoneController,
                      isMandatory: source != PhoneNumberInputSource.signup,
                    ),
                    Expanded(child: Container()),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: PhoneNumberCta(
                        formKey: _formKey,
                        phoneController: _phoneController,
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
