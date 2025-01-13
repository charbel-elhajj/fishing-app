import 'package:click_and_fish/core/entities/boat.dart';
import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/hyper_link.dart';
import 'package:flutter/material.dart';

class BoatSelectionList extends StatelessWidget {
  const BoatSelectionList({
    required this.boats,
    required this.selectionCallback,
    required this.addBoatCallback,
    super.key,
  });
  final List<Boat> boats;
  final void Function(int index) selectionCallback;
  final void Function() addBoatCallback;

  @override
  Widget build(BuildContext context) {
    return Material(
      child: ListView.separated(
        itemBuilder: (context, i) {
          if (i == boats.length) {
            return Padding(
              padding: const EdgeInsets.all(24.0),
              child: Center(
                child: HyperLink(
                  'boat_selection.add'.tr(context),
                  isBold: true,
                  callback: addBoatCallback,
                ),
              ),
            );
          }

          final imageName = ['barque', 'sail_boat', 'semi_rigid'].contains(boats[i].type.translationKey)
              ? boats[i].type.translationKey
              : 'default';

          return ListTile(
            trailing: Icon(
              Icons.keyboard_arrow_right,
              color: primaryColor,
              size: 32,
            ),
            leading: Image.asset(
              'assets/images/png/$imageName.png',
              width: 40,
              fit: BoxFit.fitWidth,
              color: lightGreyColor,
            ),
            title: CustomText(boats[i].brandAndModel),
            onTap: () => selectionCallback(i),
          );
        },
        separatorBuilder: (_, __) => const Divider(color: lightGreyColor),
        itemCount: boats.length + 1,
      ),
    );
  }
}
