import 'package:click_and_fish/core/entities/trip_request.dart';
import 'package:click_and_fish/core/entities/trip_type.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/check_box_list.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/generic_error_dialog.dart';
import 'package:click_and_fish/core/widgets/loader.dart';
import 'package:click_and_fish/features/publish/presentation/bloc/fishing_type_selection_bloc.dart';
import 'package:click_and_fish/features/publish/presentation/views/trip_description_view.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class FishingTypeSelectionView extends StatelessWidget {
  const FishingTypeSelectionView({super.key});

  static const routeName = '/publish/fishing-type-selection';

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as List?;
    final request = args?[0] as TripRequest;

    return BlocProvider(
      create: (context) => getIt<FishingTypeSelectionBloc>()..add(PageLoaded(request)),
      child: BlocBuilder<FishingTypeSelectionBloc, FishingTypeSelectionState>(
        builder: (context, state) {
          return Scaffold(
            appBar: AppBar(),
            floatingActionButtonLocation: FloatingActionButtonLocation.centerDocked,
            floatingActionButtonAnimator: FloatingActionButtonAnimator.noAnimation,
            floatingActionButton: state is FishingTypeSelectionInitial ? _buildCta(context) : null,
            body: BlocListener<FishingTypeSelectionBloc, FishingTypeSelectionState>(
              listener: (context, state) {
                if (state is LoadError) {
                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (_) => GenericErrorDialog(
                      bodyText: 'fishing_type.error_dialog.message'.tr(context),
                      ctaText: 'fishing_type.error_dialog.cta'.tr(context),
                      dismissCallback: () {
                        Navigator.of(context).pop();
                        Navigator.of(context).pop();
                      },
                    ),
                  );
                } else if (state is SelectionSuccess) {
                  Navigator.of(context).pushNamed(TripDescriptionView.routeName, arguments: [state.request]);
                }
              },
              child: _buildBody(state, context),
            ),
          );
        },
      ),
    );
  }

  SingleChildRenderObjectWidget _buildBody(FishingTypeSelectionState state, BuildContext context) {
    if (state is FishingTypeSelectionInitial) {
      return Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              'fishing_type.title'.tr(context),
              type: TextType.h1,
            ),
            const SizedBox(height: 32.0),
            Expanded(
              child: CheckBoxList<TripType>(
                elements: state.types,
                selectedElements: state.selectedTypes,
                onValueChanged: (type, value) {
                  BlocProvider.of<FishingTypeSelectionBloc>(context).add(TypeValueChanged(type, value));
                },
                displayElement: (type) => 'trip_type.${type.translationKey}'.tr(context),
              ),
            ),
          ],
        ),
      );
    } else {
      return Center(child: Loader());
    }
  }

  Padding _buildCta(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 16.0),
      child: SizedBox(
        width: double.infinity,
        child: OutlinedButton(
          onPressed: () => BlocProvider.of<FishingTypeSelectionBloc>(context).add(SubmitChoice()),
          child: Text('fishing_type.cta'.tr(context)),
        ),
      ),
    );
  }
}
