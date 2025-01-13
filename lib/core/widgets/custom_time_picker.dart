import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:wheel_picker/wheel_picker.dart';

class CustomTimePicker extends StatelessWidget {
  CustomTimePicker({
    required this.onHourChanged,
    required this.onMinuteChanged,
    required this.initialHour,
    required this.initialMinute,
    super.key,
  });

  final void Function(int index) onHourChanged;
  final void Function(int index) onMinuteChanged;
  final int initialHour;
  final int initialMinute;

  late final hoursWheel = WheelPickerController(
    itemCount: 24,
    initialIndex: initialHour,
  );

  late final minutesWheel = WheelPickerController(
    itemCount: 60,
    initialIndex: initialMinute,
    mounts: [hoursWheel],
  );

  @override
  Widget build(BuildContext context) {
    final timeWheels = <Widget>[
      for (final wheelController in [hoursWheel, minutesWheel])
        Expanded(
          child: WheelPicker(
            builder: _itemBuilder,
            controller: wheelController,
            looping: wheelController == minutesWheel,
            onIndexChanged: wheelController == minutesWheel ? onMinuteChanged : onHourChanged,
            style: _wheelStyle,
            selectedIndexColor: primaryColor,
          ),
        ),
    ];
    timeWheels.insert(1, _separator);

    return Center(
      child: SizedBox(
        width: 200.0,
        height: 200.0,
        child: Stack(
          fit: StackFit.expand,
          alignment: AlignmentDirectional.center,
          children: [
            _centerBar(context),
            Padding(
              padding: const EdgeInsets.symmetric(horizontal: 10.0),
              child: Row(
                children: [
                  ...timeWheels,
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _centerBar(BuildContext context) {
    return Center(
      child: Container(
        height: 54.0,
        decoration: BoxDecoration(
          color: transparentPrimaryColor,
          borderRadius: BorderRadius.circular(8.0),
        ),
      ),
    );
  }

  Widget _itemBuilder(BuildContext context, int index) => CustomText(
        '$index'.padLeft(2, '0'),
        copyWith: TextStyle(fontSize: 38, fontWeight: FontWeight.bold),
      );

  WheelPickerStyle get _wheelStyle => WheelPickerStyle(
        itemExtent: 48,
        squeeze: 1,
        diameterRatio: .8,
        surroundingOpacity: .25,
        magnification: 1.2,
      );

  Widget get _separator => CustomText(
        ':',
        copyWith: TextStyle(
          fontSize: 38,
          fontWeight: FontWeight.bold,
          color: primaryColor,
        ),
      );

  int get selectedHour => hoursWheel.selected;
  int get selectedMinute => minutesWheel.selected;
}
