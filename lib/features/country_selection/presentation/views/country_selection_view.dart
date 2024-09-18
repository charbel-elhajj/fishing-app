import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/features/connection/presentation/views/connection_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/loader.dart';
import 'package:click_and_fish/features/country_selection/presentation/bloc/country_selection_bloc.dart';
import 'package:click_and_fish/features/country_selection/presentation/widgets/country_selector.dart';
import 'package:click_and_fish/injection_manager.dart';

class CountrySelectionView extends StatelessWidget {
  const CountrySelectionView({super.key});

  static const routeName = '/country-selection';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<CountrySelectionBloc>()..add(const CountrySelectionStarted()),
      child: BlocListener<CountrySelectionBloc, CountrySelectionState>(
        listener: (context, state) {
          if (state is CountrySelectionLocationFetched) {
            Navigator.pushReplacementNamed(context, ConnectionView.routeName);
          }
        },
        child: BlocBuilder<CountrySelectionBloc, CountrySelectionState>(
          builder: (context, state) {
            return Scaffold(
              appBar: state is CountrySelectorDisplayed
                  ? AppBar(
                      title: CustomText(
                        'country_selection.title'.tr(context),
                        type: TextType.h1,
                      ),
                    )
                  : null,
              body: _buildBody(context, state),
            );
          },
        ),
      ),
    );
  }

  Widget _buildBody(BuildContext context, CountrySelectionState state) {
    if (state is CountrySelectorDisplayed) {
      return CountrySelector(selectedCountry: state.selectedCountry);
    }
    return const Center(child: Loader());
  }
}
