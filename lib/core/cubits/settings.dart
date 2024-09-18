import 'package:equatable/equatable.dart';
import 'package:flutter/material.dart';

class Settings extends Equatable {
  final String language;
  final String country;

  Settings({
    required this.language,
    required this.country,
  });

  Settings copyWith({
    String? language,
    String? country,
  }) {
    return Settings(
      language: language ?? this.language,
      country: country ?? this.country,
    );
  }

  Locale get locale => Locale(language, country);

  @override
  List<Object?> get props => [language];
}
