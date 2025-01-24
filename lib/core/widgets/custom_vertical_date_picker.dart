import 'package:click_and_fish/core/style/colors.dart';
import 'package:flutter/material.dart';
import 'package:syncfusion_flutter_datepicker/datepicker.dart';

class CustomVerticalDatePicker extends StatelessWidget {
  const CustomVerticalDatePicker({required this.onSelectionChanged, super.key});

  final void Function(DateTime value) onSelectionChanged;

  @override
  Widget build(BuildContext context) {
    final controller = DateRangePickerController();

    return SfDateRangePicker(
      backgroundColor: transparentColor,
      headerStyle: DateRangePickerHeaderStyle(backgroundColor: whiteColor),
      enableMultiView: true,
      navigationDirection: DateRangePickerNavigationDirection.vertical,
      navigationMode: DateRangePickerNavigationMode.scroll,
      minDate: DateTime.now(),
      controller: controller,
      onSelectionChanged: (args) {
        if (args.value != null) {
          onSelectionChanged(args.value);
          controller.selectedDate = null;
        }
      },
    );
  }
}
