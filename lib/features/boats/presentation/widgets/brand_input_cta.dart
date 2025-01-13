import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/features/boats/presentation/bloc/brand_input_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BrandInputCta extends StatelessWidget {
  const BrandInputCta({
    required this.formKey,
    required this.controller,
    super.key,
  });

  final GlobalKey<FormState> formKey;
  final TextEditingController controller;

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: () => BlocProvider.of<BrandInputBloc>(context).add(
          BrandSubmitted(
            formKey: formKey,
            brandAndModel: controller.text,
          ),
        ),
        child: Text('boat_brand_input.cta'.tr(context)),
      ),
    );
  }
}
