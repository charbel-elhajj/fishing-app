import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/features/signup/presentation/bloc/birth_date_bloc.dart';
import 'package:click_and_fish/features/signup/presentation/views/gender_selection_view.dart';
import 'package:click_and_fish/features/signup/presentation/widgets/birth_date_cta.dart';
import 'package:click_and_fish/features/signup/presentation/widgets/birth_date_form.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BirthDateView extends StatelessWidget {
  BirthDateView({super.key});

  static const routeName = '/connection/birth-date';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<BirthDateBloc>(),
      child: Scaffold(
        appBar: AppBar(),
        body: BlocListener<BirthDateBloc, BirthDateState>(
          listener: (context, state) {
            if (state is BirthDateSuccess) {
              Navigator.of(context).pushNamed(GenderSelectionView.routeName);
            }
          },
          child: BlocBuilder<BirthDateBloc, BirthDateState>(
            builder: (context, state) {
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      'birth_date.title'.tr(context),
                      type: TextType.h1,
                    ),
                    const SizedBox(height: 16.0),
                    BirthDateForm(
                      state: state,
                    ),
                    Expanded(child: Container()),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: BirthDateCta(),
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
