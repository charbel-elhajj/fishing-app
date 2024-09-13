import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/features/signup/presentation/bloc/level_selection_bloc.dart';
import 'package:click_and_fish/features/signup/presentation/views/signup_submission_view.dart';
import 'package:click_and_fish/features/signup/presentation/widgets/level_selector.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LevelSelectionView extends StatelessWidget {
  LevelSelectionView({super.key});

  static const routeName = '/connection/level-selection';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<LevelSelectionBloc>(),
      child: Scaffold(
        appBar: AppBar(),
        body: BlocListener<LevelSelectionBloc, LevelSelectionState>(
          listener: (context, state) {
            if (state is LevelSelectionSuccess) {
              Navigator.of(context).pushNamed(SignupSubmissionView.routeName);
            }
          },
          child: BlocBuilder<LevelSelectionBloc, LevelSelectionState>(
            builder: (context, state) {
              return Padding(
                padding: const EdgeInsets.all(16.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      'level_selection.title'.tr(context),
                      type: TextType.h1,
                    ),
                    const SizedBox(height: 32.0),
                    Expanded(
                      child: LevelSelector(
                        onSelection: (value) => BlocProvider.of<LevelSelectionBloc>(context).add(
                          LevelSelected(value),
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
