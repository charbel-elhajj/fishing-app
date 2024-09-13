import 'package:bloc/bloc.dart';
import 'package:click_and_fish/core/cubits/settings.dart';
import 'package:click_and_fish/core/utils/constants.dart';

class SettingsCubit extends Cubit<Settings> {
  SettingsCubit()
      : super(
          Settings(
            language: defaultLocale.languageCode,
            country: defaultCountryCode,
            selectedCountry: defaultCountryCode,
          ),
        );

  void updateSettings(Settings settings) {
    emit(settings);
  }
}
