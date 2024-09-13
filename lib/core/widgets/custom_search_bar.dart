import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/style/text_style.dart';
import 'package:flutter/material.dart';

class CustomSearchBar extends StatelessWidget {
  const CustomSearchBar({super.key, this.onSubmitted});

  final void Function(String value)? onSubmitted;

  @override
  Widget build(BuildContext context) {
    return SearchBar(
      onSubmitted: onSubmitted,
      backgroundColor: MaterialStatePropertyAll(lightBackgroundGreyColor),
      surfaceTintColor: MaterialStatePropertyAll(transparentColor),
      elevation: MaterialStatePropertyAll(1),
      padding: MaterialStatePropertyAll(EdgeInsets.symmetric(horizontal: 8.0)),
      leading: Icon(Icons.search, color: greyTextColor),
      textStyle: MaterialStatePropertyAll(bodyStyle.copyWith(color: greyTextColor)),
    );
  }
}
