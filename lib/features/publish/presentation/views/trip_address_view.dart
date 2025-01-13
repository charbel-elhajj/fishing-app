import 'package:click_and_fish/core/entities/trip_request.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/address_list_tile.dart';
import 'package:click_and_fish/core/widgets/custom_divider.dart';
import 'package:click_and_fish/core/widgets/custom_search_bar.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/loader.dart';
import 'package:click_and_fish/features/publish/presentation/bloc/trip_address_bloc.dart';
import 'package:click_and_fish/features/publish/presentation/views/trip_date_selection_view.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TripAddressView extends StatelessWidget {
  const TripAddressView({super.key});

  static const routeName = '/publish/trip-address';

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as List?;
    final request = args?[0] as TripRequest;

    return BlocProvider(
      create: (context) => getIt<TripAddressBloc>()..add(PageLoaded(request: request)),
      child: Scaffold(
        appBar: AppBar(),
        body: BlocListener<TripAddressBloc, TripAddressState>(
          listener: (context, state) {
            if (state is AddressSelectionSuccess) {
              Navigator.of(context).pushNamed(
                TripDateSelectionView.routeName,
                arguments: [state.request],
              );
            }
          },
          child: BlocBuilder<TripAddressBloc, TripAddressState>(
            builder: (context, state) {
              if (state is ShowingSearchResults) {
                return Padding(
                  padding: EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        'trip_address.title'.tr(context),
                        type: TextType.h1,
                      ),
                      const SizedBox(height: 16.0),
                      CustomSearchBar(
                        hintText: 'trip_address.hint'.tr(context),
                        onSubmitted: (value) => BlocProvider.of<TripAddressBloc>(context).add(SearchRequested(value)),
                      ),
                      const SizedBox(height: 16.0),
                      if (state.addresses.isNotEmpty)
                        Expanded(
                          child: ListView.separated(
                            itemBuilder: (_, index) => AddressListTile(
                              address: state.addresses[index],
                              onTap: (value) => BlocProvider.of<TripAddressBloc>(context).add(AddressSelected(value)),
                            ),
                            separatorBuilder: (_, __) => CustomDivider(),
                            itemCount: state.addresses.length,
                          ),
                        ),
                    ],
                  ),
                );
              } else {
                return Center(
                  child: Loader(),
                );
              }
            },
          ),
        ),
      ),
    );
  }
}
