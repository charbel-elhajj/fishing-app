import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/utils/navigation_enums.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/loader.dart';
import 'package:click_and_fish/features/boats/presentation/views/boat_type_selection_view.dart';
import 'package:click_and_fish/features/publish/presentation/bloc/boat_selection_bloc.dart';
import 'package:click_and_fish/features/publish/presentation/views/trip_address_view.dart';
import 'package:click_and_fish/features/publish/presentation/widgets/boat_selection_list.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BoatSelectionView extends StatelessWidget {
  const BoatSelectionView({super.key});

  static const routeName = '/publish/boat-selection';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<BoatSelectionBloc>()..add(PageLoaded()),
      child: Scaffold(
        appBar: AppBar(),
        body: BlocListener<BoatSelectionBloc, BoatSelectionState>(
          listener: (context, state) {
            if (state is BoatSelectionSuccess) {
              Navigator.of(context).pushNamed(TripAddressView.routeName, arguments: [state.tripRequest]);
            }
          },
          child: BlocBuilder<BoatSelectionBloc, BoatSelectionState>(
            builder: (context, state) {
              if (state is ChoosingBoat) {
                return Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        'boat_selection.title'.tr(context),
                        type: TextType.h1,
                      ),
                      const SizedBox(height: 16.0),
                      Expanded(
                        child: BoatSelectionList(
                          boats: state.boats,
                          selectionCallback: (i) => BlocProvider.of<BoatSelectionBloc>(context).add(BoatSelected(i)),
                          addBoatCallback: () async {
                            await Navigator.pushNamed(
                              context,
                              BoatTypeSelectionView.routeName,
                              arguments: [BoatCreationSource.publish],
                            );

                            BlocProvider.of<BoatSelectionBloc>(context).add(PageLoaded());
                          },
                        ),
                      ),
                    ],
                  ),
                );
              } else {
                return Center(child: Loader());
              }
            },
          ),
        ),
      ),
    );
  }
}
