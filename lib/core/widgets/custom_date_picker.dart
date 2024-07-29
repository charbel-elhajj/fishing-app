import 'package:fish_mate/core/entities/supported_date_format.dart';
import 'package:fish_mate/core/utils/extensions.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

class CustomDatePicker extends StatefulWidget {
  CustomDatePicker({
    required this.onDateSelected,
    this.errorMessage,
    super.key,
    this.minDate,
    this.maxDate,
  });

  final void Function(DateTime? value) onDateSelected;
  final String? errorMessage;
  final DateTime? minDate;
  final DateTime? maxDate;

  @override
  _CustomDatePickerState createState() => _CustomDatePickerState();
}

class _CustomDatePickerState extends State<CustomDatePicker> {
  TextEditingController _controller = TextEditingController();
  DateTime? _selectedDate;

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  void _pickDate() async {
    DateTime? picked = await showDatePicker(
      context: context,
      initialDate: _selectedDate ?? widget.maxDate ?? DateTime.now(),
      firstDate: widget.minDate ?? DateTime(1900),
      lastDate: widget.maxDate ?? DateTime(2100),
      initialEntryMode: DatePickerEntryMode.input,
      locale: _locale.countryCode == null ? Locale('en', 'GB') : _locale,
      cancelText: 'date_picker.cancel'.tr(context),
      confirmText: 'date_picker.ok'.tr(context),
      fieldHintText: _dateFormat.hintText,
      helpText: 'date_picker.help_text'.tr(context),
      fieldLabelText: 'date_picker.field_label'.tr(context),
      errorFormatText: 'date_picker.error.format'.tr(context),
      errorInvalidText: 'date_picker.error.invalid'.tr(context),
    );
    if (picked != null) {
      setState(() {
        _selectedDate = picked;
        _controller.text = DateFormat(_dateFormat.format).format(picked);
      });
      widget.onDateSelected(picked);
    }
  }

  void _clearDate() {
    setState(() {
      _selectedDate = null;
      _controller.clear();
    });
    widget.onDateSelected(null);
  }

  @override
  Widget build(BuildContext context) {
    return TextFormField(
      controller: _controller,
      readOnly: true,
      decoration: InputDecoration(
        errorText: widget.errorMessage,
        hintText: _dateFormat.hintText,
        suffixIcon: _selectedDate != null
            ? IconButton(
                icon: Icon(Icons.clear),
                onPressed: _clearDate,
              )
            : Icon(Icons.calendar_today),
      ),
      onTap: _pickDate,
    );
  }

  SupportedDateFormat get _dateFormat => SupportedDateFormat.getDateFormat(_countryCode);

  String? get _countryCode => _locale.countryCode;
  Locale get _locale => Localizations.localeOf(context);
}
