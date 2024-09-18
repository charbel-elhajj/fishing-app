import 'package:click_and_fish/core/cubits/settings_cubit.dart';
import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class DurationTimeline extends StatelessWidget {
  const DurationTimeline({required this.start, required this.end, super.key});

  final DateTime start;
  final DateTime end;

  @override
  Widget build(BuildContext context) {
    final locale = BlocProvider.of<SettingsCubit>(context).state.locale;
    final dateFormat = DateFormat.Hm(locale.toString());
    final startTime = dateFormat.format(start);
    final endTime = dateFormat.format(end);
    final duration = end.difference(start).toReadableString();
    final sizedBox = SizedBox(width: 4.0);

    return Row(
      children: [
        Column(
          children: [
            CustomText(
              startTime,
              type: TextType.h3,
              copyWith: TextStyle(color: primaryColor, fontWeight: FontWeight.bold),
            ),
            CustomText(
              'search_result.start_time'.tr(context),
              copyWith: TextStyle(color: primaryColor, fontSize: 12.0),
            ),
          ],
        ),
        sizedBox,
        Column(
          children: [
            _timeline,
            CustomText(
              duration,
              copyWith: TextStyle(color: greyTextColor, fontSize: 12.0),
            ),
          ],
        ),
        sizedBox,
        Column(
          children: [
            CustomText(
              endTime,
              type: TextType.h3,
              copyWith: TextStyle(color: primaryColor, fontWeight: FontWeight.bold),
            ),
            CustomText(
              'search_result.end_time'.tr(context),
              copyWith: TextStyle(color: primaryColor, fontSize: 12.0),
            ),
          ],
        ),
      ],
    );
  }

  Widget get _circle => Container(
        height: 16.0,
        width: 16.0,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(
            color: primaryColor,
            width: 4.0,
          ),
        ),
      );

  Widget get _line => Container(
        height: 4.0,
        color: primaryColor,
        width: 44.0,
      );

  Widget get _timeline => Row(children: [_circle, _line, _circle]);
}
