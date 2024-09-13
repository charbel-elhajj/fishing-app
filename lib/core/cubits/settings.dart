import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class Settings extends Equatable {
  final String language;
  final String country;
  final String selectedCountry;

  Settings({
    required this.language,
    required this.country,
    required this.selectedCountry,
  });

  Settings copyWith({
    String? language,
    String? country,
    String? selectedCountry,
  }) {
    return Settings(
      language: language ?? this.language,
      country: country ?? this.country,
      selectedCountry: selectedCountry ?? this.selectedCountry,
    );
  }

  Locale get locale => Locale(language, country);

  @override
  List<Object?> get props => [language];
}
