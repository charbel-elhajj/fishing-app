import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/features/signup/presentation/bloc/phone_number_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PhoneNumberCta extends StatelessWidget {
  const PhoneNumberCta({
    required this.formKey,
    required this.phoneController,
    super.key,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController phoneController;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: () {
          BlocProvider.of<PhoneNumberBloc>(context).add(FormSubmitted(formKey, phoneController.text));
        },
        child: Text('phone_number.cta'.tr(context)),
      ),
    );
  }
}
