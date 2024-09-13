import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/features/trip_search/domain/entities/location.dart';
import 'package:click_and_fish/features/trip_search/presentation/bloc/location_search_bloc.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class LocationListTile extends StatelessWidget {
  const LocationListTile({required this.location, super.key});

  final Location location;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: CustomText(
        location.city,
        type: TextType.h4,
        copyWith: TextStyle(
          color: primaryActiveColor,
          fontWeight: FontWeight.bold,
        ),
      ),
      subtitle: CustomText(
        location.description,
        copyWith: TextStyle(color: greyTextColor),
      ),
      trailing: Icon(Icons.keyboard_arrow_right),
      onTap: () => BlocProvider.of<LocationSearchBloc>(context).add(LocationSearchSelected(location)),
    );
  }
}
