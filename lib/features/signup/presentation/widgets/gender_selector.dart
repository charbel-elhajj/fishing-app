import 'package:enum_to_string/enum_to_string.dart';
import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/utils/enums.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class GenderSelector extends StatelessWidget {
  const GenderSelector({required this.onSelection, super.key});

  final void Function(Genders value) onSelection;

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      itemBuilder: _buildItems,
      itemCount: _genderList.length,
      separatorBuilder: (_, __) => const Divider(
        color: lightGreyColor,
      ),
    );
  }

  Widget? _buildItems(BuildContext context, int index) {
    final gender = _genderList[index];
    final translationKey = EnumToString.convertToString(gender);

    return ListTile(
      title: CustomText(
        'gender.$translationKey'.tr(context),
        type: TextType.h4,
        copyWith: TextStyle(color: primaryColor, fontWeight: FontWeight.bold),
      ),
      trailing: Icon(
        Icons.keyboard_arrow_right,
        color: primaryColor,
        size: 32,
      ),
      onTap: () => onSelection(gender),
    );
  }

  List<Genders> get _genderList => Genders.values;
}
