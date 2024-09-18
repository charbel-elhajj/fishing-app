import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_search_bar.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/error_container.dart';
import 'package:click_and_fish/core/widgets/loader.dart';
import 'package:click_and_fish/features/trip_search/domain/entities/location.dart';
import 'package:click_and_fish/features/trip_search/presentation/bloc/location_search_bloc.dart';
import 'package:click_and_fish/features/trip_search/presentation/widgets/location_list_tile.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LocationSearchView extends StatelessWidget {
  const LocationSearchView({super.key});

  static const routeName = '/main/search/location';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<LocationSearchBloc>()..add(LocationSearchStarted()),
      child: BlocListener<LocationSearchBloc, LocationSearchState>(
        listener: (context, state) {
          if (state is LocationSearchSuccess) {
            Navigator.of(context).pop(state.selectedLocation);
          }
        },
        child: Scaffold(
          appBar: AppBar(),
          body: BlocBuilder<LocationSearchBloc, LocationSearchState>(
            builder: (context, state) {
              if (state is LocationSearchInProgress) {
                return Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 16.0),
                  child: Column(
                    children: [
                      CustomText(
                        'location_search.title'.tr(context),
                        type: TextType.h1,
                      ),
                      SizedBox(height: 16),
                      CustomSearchBar(
                        onSubmitted: (value) => BlocProvider.of<LocationSearchBloc>(context).add(
                          LocationSearchQuerySubmitted(value),
                        ),
                      ),
                      SizedBox(height: 16),
                      if (state.hasError) ErrorContainer(errorMessage: 'location_search.error'.tr(context)),
                      if (state.locations.isNotEmpty) _buildLocationList(state.locations),
                      if (state.locations.isEmpty && state.previousLocations.isNotEmpty) ...[
                        Row(
                          children: [
                            Icon(Icons.access_time),
                            SizedBox(width: 16.0),
                            CustomText('location_search.previously_search'.tr(context)),
                          ],
                        ),
                        _buildLocationList(state.previousLocations),
                      ]
                    ],
                  ),
                );
              }

              return Center(
                child: Loader(),
              );
            },
          ),
        ),
      ),
    );
  }

  Widget _buildLocationList(List<Location> locations) {
    return Expanded(
      child: ListView.separated(
        itemBuilder: (_, index) => LocationListTile(
          key: Key(locations[index].id),
          location: locations[index],
        ),
        itemCount: locations.length,
        separatorBuilder: (_, __) => Divider(color: greyColor),
      ),
    );
  }
}
