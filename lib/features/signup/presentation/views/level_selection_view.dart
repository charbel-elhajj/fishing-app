import 'package:fish_mate/core/utils/extensions.dart';
import 'package:fish_mate/core/widgets/custom_text.dart';
import 'package:fish_mate/features/signup/presentation/bloc/level_selection_bloc.dart';
import 'package:fish_mate/features/signup/presentation/views/signup_submission_view.dart';
import 'package:fish_mate/features/signup/presentation/widgets/level_selector.dart';
import 'package:fish_mate/injection_manager.dart';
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
