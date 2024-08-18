import 'package:flutter/material.dart';
import 'package:flutter_i18n/flutter_i18n.dart';
import 'package:intl/intl.dart';

extension I18nString on String {
  String tr(
    BuildContext context, {
    Map<String, String>? translationParams,
  }) {
    return FlutterI18n.translate(context, this, translationParams: translationParams);
  }
}

extension EmailObfuscation on String {
  String obfuscateEmail() {
    final firstLetter = this[0];
    final domain = this.split('@').last;

    return '$firstLetter****@$domain';
  }
}

extension DurationToString on Duration {
  String toReadableString() => '${this.inHours} h ${this.inMinutes % 60}';
}

extension HumanReadable on DateTime {
  String toHumanReadable(Locale locale) {
    final dateFormat = DateFormat.yMMMMEEEEd(locale.toString());
    final formattedDate = dateFormat.format(this);

    return formattedDate;
  }
}
