import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:flutter/material.dart';

Future<void> showCustomDatePicker({
  required BuildContext context,
  required Locale locale,
  required void Function(DateTime) onSelected,
  DateTime? initialDate,
  DateTime? firstDate,
  DateTime? lastDate,
  String? fieldHintText,
  DatePickerEntryMode? initialEntryMode,
}) async {
  DateTime? picked = await showDatePicker(
    context: context,
    initialDate: initialDate ?? DateTime.now(),
    firstDate: firstDate ?? DateTime(1900),
    lastDate: lastDate ?? DateTime(2100),
    initialEntryMode: initialEntryMode ?? DatePickerEntryMode.calendar,
    locale: locale,
    cancelText: 'date_picker.cancel'.tr(context),
    confirmText: 'date_picker.ok'.tr(context),
    fieldHintText: fieldHintText,
    helpText: 'date_picker.help_text'.tr(context),
    fieldLabelText: 'date_picker.field_label'.tr(context),
    errorFormatText: 'date_picker.error.format'.tr(context),
    errorInvalidText: 'date_picker.error.invalid'.tr(context),
  );
  if (picked != null) {
    onSelected(picked);
  }
}
