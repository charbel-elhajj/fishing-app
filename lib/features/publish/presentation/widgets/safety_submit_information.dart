import 'package:click_and_fish/features/publish/presentation/widgets/safety_general_information.dart';
import 'package:click_and_fish/features/publish/presentation/widgets/safety_item_list_tile.dart';
import 'package:enum_to_string/enum_to_string.dart';
import 'package:flutter/material.dart';

class SafetySubmitInformation extends StatelessWidget {
  const SafetySubmitInformation({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemBuilder: (_, index) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: SafetyItemsListTile(
          type: SafetyLevel.values[index],
          imageKeyOverride: EnumToString.convertToString(SafetyItemType.values[index]),
          infoCallback: () {},
        ),
      ),
      itemCount: SafetyLevel.values.length,
    );
  }
}

enum SafetyLevel { basic, cost, mid_shore }
