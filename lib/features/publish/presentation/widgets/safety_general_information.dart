import 'package:click_and_fish/features/publish/presentation/widgets/safety_item_list_tile.dart';
import 'package:flutter/material.dart';

class SafetyGeneralInformation extends StatelessWidget {
  const SafetyGeneralInformation({super.key});

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      itemBuilder: (_, index) => Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16.0),
        child: SafetyItemsListTile(
          type: SafetyItemType.values[index],
        ),
      ),
      itemCount: SafetyItemType.values.length,
    );
  }
}

enum SafetyItemType { jacket, kit, extinguisher, communication }
