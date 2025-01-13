import 'package:click_and_fish/core/entities/trip_request.dart';
import 'package:click_and_fish/core/utils/enums.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/check_box_list.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/loader.dart';
import 'package:click_and_fish/features/publish/presentation/bloc/trip_level_selection_bloc.dart';
import 'package:click_and_fish/features/publish/presentation/views/trip_participants_number_input_view.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TripLevelSelectionView extends StatelessWidget {
  const TripLevelSelectionView({super.key});

  static const routeName = '/publish/trip-level';

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as List?;
    final request = args?[0] as TripRequest;

    return BlocProvider(
      create: (context) => getIt<TripLevelSelectionBloc>()..add(PageLoaded(request)),
      child: Scaffold(
        appBar: AppBar(),
        body: BlocListener<TripLevelSelectionBloc, TripLevelSelectionState>(
          listener: (context, state) {
            if (state is LevelSelectionSuccess) {
              Navigator.of(context).pushNamed(
                TripParticipantsNumberInputView.routeName,
                arguments: [state.request],
              );
            }
          },
          child: Padding(
            padding: const EdgeInsets.all(16.0),
            child: BlocBuilder<TripLevelSelectionBloc, TripLevelSelectionState>(
              builder: (context, state) {
                if (state is TripLevelSelectionInitial) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        'trip_level.title'.tr(context),
                        type: TextType.h1,
                      ),
                      const SizedBox(height: 32.0),
                      Expanded(
                        child: CheckBoxList<Levels>(
                          elements: [Levels.beginner, Levels.intermediate, Levels.advanced],
                          selectedElements: state.selectedLevels,
                          displayElement: (l) {
                            final key = levelToString(l);

                            return 'level.$key'.tr(context);
                          },
                          onValueChanged: (level, value) {
                            BlocProvider.of<TripLevelSelectionBloc>(context).add(LevelValueChanged(level, value));
                          },
                        ),
                      ),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          onPressed: () {
                            BlocProvider.of<TripLevelSelectionBloc>(context).add(SubmitChoice());
                          },
                          child: Text('trip_level.cta'.tr(context)),
                        ),
                      ),
                      const SizedBox(height: 16.0),
                    ],
                  );
                } else {
                  return Center(child: Loader());
                }
              },
            ),
          ),
        ),
      ),
    );
  }
}
