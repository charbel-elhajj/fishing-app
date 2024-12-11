import 'package:click_and_fish/core/entities/address_prediction.dart';
import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class AddressListTile extends StatelessWidget {
  const AddressListTile({
    required this.address,
    required this.onTap,
    super.key,
  });

  final AddressPrediction address;
  final void Function(AddressPrediction address) onTap;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: CustomText(
        _title,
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

  String get _title => address.description.split(', ').first;

  String get _subtitle {
    final parts = address.description.split(', ');
    parts.removeAt(0);

    return parts.join(', ');
  }
}
