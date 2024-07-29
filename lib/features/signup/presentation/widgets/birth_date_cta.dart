import 'package:fish_mate/core/utils/extensions.dart';
import 'package:fish_mate/features/signup/presentation/bloc/birth_date_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BirthDateCta extends StatelessWidget {
  const BirthDateCta({super.key});

  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: double.infinity,
      child: OutlinedButton(
        onPressed: () {
          BlocProvider.of<BirthDateBloc>(context).add(BirthDateSubmitted());
        },
        child: Text('birth_date.cta'.tr(context)),
      ),
    );
  }
}
