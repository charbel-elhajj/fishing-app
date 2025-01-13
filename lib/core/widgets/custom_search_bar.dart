import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/style/text_style.dart';
import 'package:flutter/material.dart';

class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar({super.key, this.onSubmitted, this.hintText});

  final void Function(String value)? onSubmitted;
  final String? hintText;

  @override
  Widget build(BuildContext context) {
    return SearchBar(
      hintText: hintText,
      onSubmitted: onSubmitted,
      backgroundColor: WidgetStatePropertyAll(lightBackgroundGreyColor),
      surfaceTintColor: WidgetStatePropertyAll(transparentColor),
      elevation: WidgetStatePropertyAll(1),
      padding: WidgetStatePropertyAll(EdgeInsets.symmetric(horizontal: 8.0)),
      leading: Icon(Icons.search, color: greyTextColor),
      textStyle: WidgetStatePropertyAll(bodyStyle.copyWith(color: greyTextColor)),
    );
  }
}
