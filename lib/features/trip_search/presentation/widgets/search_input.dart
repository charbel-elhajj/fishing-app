import 'package:fish_mate/core/style/colors.dart';
import 'package:fish_mate/core/utils/extensions.dart';
import 'package:fish_mate/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class SearchInput extends StatelessWidget {
  const SearchInput({super.key});

  @override
  Widget build(BuildContext context) {
    final divider = Divider(color: greyTextColor);
    final primaryColor = Theme.of(context).colorScheme.primary;
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 44.0),
      child: Container(
        decoration: BoxDecoration(
          color: Theme.of(context).colorScheme.inversePrimary,
          borderRadius: BorderRadius.circular(12),
        ),
        child: Column(
          children: [
            ListTile(
              iconColor: primaryColor,
              leading: Icon(Icons.location_on_outlined),
              title: CustomText(
                'search.location'.tr(context),
                copyWith: TextStyle(color: greyTextColor),
              ),
            ),
            divider,
            ListTile(
              iconColor: primaryColor,
              leading: Icon(Icons.calendar_today_outlined),
              title: CustomText(
                'search.date'.tr(context),
                copyWith: TextStyle(color: greyTextColor),
              ),
            ),
            divider,
            ListTile(
              iconColor: primaryColor,
              leading: Icon(Icons.people_outline),
              title: CustomText(
                'search.people'.tr(context),
                copyWith: TextStyle(color: greyTextColor),
              ),
            ),
            divider,
            ListTile(
              iconColor: primaryColor,
              leading: Icon(Icons.child_care),
              title: CustomText(
                'search.children'.tr(context),
                copyWith: TextStyle(color: greyTextColor),
              ),
            ),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {},
                child: Text('search.cta'.tr(context)),
                style: ButtonStyle(
                  shape: MaterialStateProperty.all(
                    RoundedRectangleBorder(
                      borderRadius: BorderRadius.vertical(bottom: Radius.circular(12.0)),
                    ),
                  ),
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
