import 'package:click_and_fish/core/widgets/loader.dart';
import 'package:click_and_fish/features/trip_search/domain/entities/trip_search_request.dart';
import 'package:click_and_fish/features/trip_search/presentation/bloc/search_result_bloc.dart';
import 'package:click_and_fish/features/trip_search/presentation/widgets/search_filters_summary.dart';
import 'package:click_and_fish/features/trip_search/presentation/widgets/trip_list_item.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchResultView extends StatelessWidget {
  const SearchResultView({super.key});

  static const routeName = '/main/search/result';

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as List;
    final request = args[0] as TripSearchRequest;

    return BlocProvider(
      create: (context) => getIt<SearchResultBloc>()..add(PageLoaded(request)),
      child: BlocBuilder<SearchResultBloc, SearchResultState>(
        builder: (context, state) {
          return Scaffold(
            body: state is SearchResultSuccess
                ? SafeArea(
                    child: Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: Column(
                        children: [
                          SearchFilterSummary(request: state.request),
                          SizedBox(
                            height: 16.0,
                          ),
                          Expanded(
                            child: ListView.separated(
                              itemBuilder: (context, i) => TripListItem(trip: state.trips[i]),
                              itemCount: state.trips.length,
                              separatorBuilder: (_, __) => SizedBox(height: 16.0),
                            ),
                          )
                        ],
                      ),
                    ),
                  )
                : Center(child: Loader()),
          );
        },
      ),
    );
  }
}
