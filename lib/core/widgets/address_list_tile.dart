import 'package:click_and_fish/core/entities/address.dart';
import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class AddressListTile extends StatelessWidget {
  const AddressListTile({
    required this.address,
    required this.onTap,
    super.key,
  });

  final Address address;
  final void Function(Address address) onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: CustomText(
        address.streetAddress,
        type: TextType.h4,
        isMultiline: false,
        copyWith: TextStyle(color: primaryColor, fontWeight: FontWeight.bold),
      ),
      subtitle: CustomText(_subtitle),
      trailing: Icon(
        Icons.keyboard_arrow_right,
        color: primaryColor,
        size: 32,
      ),
      onTap: () => onTap(address),
    );
  }

  String get _subtitle => '${address.postalCode} ${address.city}, ${address.country}';
}
