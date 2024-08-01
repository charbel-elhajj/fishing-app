import 'package:bloc/bloc.dart';
import 'package:fish_mate/core/cubits/settings.dart';
import 'package:fish_mate/core/utils/constants.dart';

class SettingsCubit extends Cubit<Settings> {
  SettingsCubit()
      : super(
          Settings(
            language: defaultLocale.languageCode,
            country: defaultCountryCode,
          ),
        );

  void updateSettings(Settings settings) {
    emit(settings);
  }
}
