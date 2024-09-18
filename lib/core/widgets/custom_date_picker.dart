import 'package:click_and_fish/core/entities/supported_date_format.dart';
import 'package:click_and_fish/core/utils/show_custom_date_picker.dart';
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
    await showCustomDatePicker(
      context: context,
      locale: _locale.countryCode == null ? Locale('en', 'GB') : _locale,
      initialDate: _selectedDate ?? widget.maxDate ?? DateTime.now(),
      firstDate: widget.minDate ?? DateTime(1900),
      lastDate: widget.maxDate ?? DateTime(2100),
      initialEntryMode: DatePickerEntryMode.input,
      fieldHintText: _dateFormat.hintText,
      onSelected: (picked) {
        setState(() {
          _selectedDate = picked;
          _controller.text = DateFormat(_dateFormat.format).format(picked);
        });
        widget.onDateSelected(picked);
      },
    );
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
