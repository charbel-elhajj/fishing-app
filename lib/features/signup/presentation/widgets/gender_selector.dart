import 'package:click_and_fish/core/widgets/custom_selector.dart';
import 'package:enum_to_string/enum_to_string.dart';
import 'package:click_and_fish/core/utils/enums.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:flutter/material.dart';

class GenderSelector extends StatelessWidget {
  const GenderSelector({required this.onSelection, super.key});

  final void Function(Genders value) onSelection;

  @override
  Widget build(BuildContext context) {
    return CustomSelector<Genders>(
      display: (g) => _translate(context, g),
      items: _genderList,
      onSelection: onSelection,
    );
  }

  String _translate(BuildContext context, Genders gender) {
    final translationKey = EnumToString.convertToString(gender);

    return 'gender.$translationKey'.tr(context);
  }

  List<Genders> get _genderList => Genders.values;
}
