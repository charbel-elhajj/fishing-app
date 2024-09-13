import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/features/trip_search/presentation/bloc/search_bloc.dart';
import 'package:click_and_fish/features/trip_search/presentation/views/search_result_view.dart';
import 'package:click_and_fish/features/trip_search/presentation/widgets/search_input.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchView extends StatelessWidget {
  const SearchView({super.key});

  static const routeName = '/main/search';

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final bottomPadding = screenHeight / 3;

    return BlocProvider(
      create: (context) => getIt<SearchBloc>(),
      child: BlocListener<SearchBloc, SearchState>(
        listener: (context, state) {
          if (state is SearchSubmitSuccess) {
            Navigator.of(context).pushNamed(SearchResultView.routeName, arguments: [state.request]);
          }
        },
        child: Scaffold(
          body: Stack(
            children: [
              Positioned(
                left: 0,
                right: 0,
                bottom: bottomPadding,
                child: Image.asset(
                  'assets/images/png/search-image.png',
                  fit: BoxFit.contain,
                ),
              ),
              Positioned(
                bottom: bottomPadding,
                left: 0,
                right: 0,
                child: Container(
                  height: screenHeight * 0.4,
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.topCenter,
                      end: Alignment.bottomCenter,
                      colors: [
                        transparentColor,
                        Theme.of(context).colorScheme.inversePrimary.withOpacity(0.1),
                        Theme.of(context).colorScheme.inversePrimary.withOpacity(0.1),
                        Theme.of(context).colorScheme.inversePrimary,
                        Theme.of(context).colorScheme.inversePrimary,
                      ],
                    ),
                  ),
                ),
              ),
              Positioned(
                left: 32,
                right: 32,
                top: 60,
                child: CustomText(
                  'search.title'.tr(context),
                  type: TextType.h1,
                  textAlign: TextAlign.center,
                ),
              ),
              Positioned(
                top: screenHeight * 0.4,
                left: 0,
                right: 0,
                child: SearchInput(),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
