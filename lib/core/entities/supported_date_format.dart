class SupportedDateFormat {
  final String country;
  final String hintText;
  final String format;

  SupportedDateFormat({
    required this.country,
    required this.hintText,
    required this.format,
  });

  static SupportedDateFormat getDateFormat(String? countryCode) {
    final supportedDateFormat = supportedDateFormats.where((s) => s.country == countryCode).firstOrNull;

    return supportedDateFormat ?? supportedDateFormats.first;
  }
}

final supportedDateFormats = [
  SupportedDateFormat(country: 'GB', hintText: 'dd/MM/yyyy', format: 'dd/MM/yyyy'),
  SupportedDateFormat(country: 'US', hintText: 'MM/dd/yyyy', format: 'MM/dd/yyyy'),
  SupportedDateFormat(country: 'FR', hintText: 'JJ/MM/AAAA', format: 'dd/MM/yyyy'),
  SupportedDateFormat(country: 'BE', hintText: 'dd/MM/yyyy', format: 'dd/MM/yyyy'),
  SupportedDateFormat(country: 'NL', hintText: 'dd-MM-yyyy', format: 'dd-MM-yyyy'),
  SupportedDateFormat(country: 'IT', hintText: 'gg/MM/aaaa', format: 'dd/MM/yyyy'),
];
