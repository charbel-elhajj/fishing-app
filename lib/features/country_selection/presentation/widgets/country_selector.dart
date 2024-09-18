import 'package:click_and_fish/core/utils/constants.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:click_and_fish/features/country_selection/presentation/bloc/country_selection_bloc.dart';

class CountrySelector extends StatelessWidget {
  const CountrySelector({
    super.key,
    this.selectedCountry,
  });

  final String? selectedCountry;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Expanded(
          child: SingleChildScrollView(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.start,
              children: supportedCountries.map((country) {
                final countryName = 'country_selection.$country'.tr(context);
                final currency = currencies[country];

                return RadioListTile<String>(
                  title: Text('$countryName - $currency'),
                  value: country,
                  controlAffinity: ListTileControlAffinity.trailing,
                  groupValue: submittableCountry,
                  onChanged: (value) {
                    if (value != null) {
                      BlocProvider.of<CountrySelectionBloc>(context).add(SelectCountry(value));
                    }
                  },
                );
              }).toList(),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.symmetric(vertical: 16.0, horizontal: 32.0),
          child: SizedBox(
            width: double.infinity,
            child: OutlinedButton(
              onPressed: () => BlocProvider.of<CountrySelectionBloc>(context).add(SubmitCountry(submittableCountry)),
              child: Text('country_selection.submit'.tr(context)),
            ),
          ),
        ),
        const SizedBox(height: 32.0)
      ],
    );
  }

  String get submittableCountry => selectedCountry ?? supportedCountries.first;
}
