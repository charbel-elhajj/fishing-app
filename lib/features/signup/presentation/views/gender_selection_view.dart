import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/features/signup/presentation/bloc/gender_selection_bloc.dart';
import 'package:click_and_fish/features/signup/presentation/views/level_selection_view.dart';
import 'package:click_and_fish/features/signup/presentation/widgets/gender_selector.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class GenderSelectionView extends StatelessWidget {
  GenderSelectionView({super.key});

  static const routeName = '/connection/gender-selection';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<GenderSelectionBloc>(),
      child: Scaffold(
        appBar: AppBar(),
        body: BlocListener<GenderSelectionBloc, GenderSelectionState>(
          listener: (context, state) {
            if (state is GenderSelectionSuccess) {
              Navigator.of(context).pushNamed(LevelSelectionView.routeName);
            }
          },
          child: BlocBuilder<GenderSelectionBloc, GenderSelectionState>(
            builder: (context, state) {
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      'gender_selection.title'.tr(context),
                      type: TextType.h1,
                    ),
                    const SizedBox(height: 32.0),
                    Expanded(
                      child: GenderSelector(
                        onSelection: (value) => BlocProvider.of<GenderSelectionBloc>(context).add(
                          GenderSelected(value),
                        ),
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
