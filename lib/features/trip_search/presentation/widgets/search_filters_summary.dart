import 'package:click_and_fish/core/cubits/settings_cubit.dart';
import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/features/trip_search/domain/entities/trip_search_request.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class SearchFilterSummary extends StatelessWidget {
  const SearchFilterSummary({required this.request, super.key});
  final TripSearchRequest request;

  @override
  Widget build(BuildContext context) {
    final locale = BlocProvider.of<SettingsCubit>(context).state.locale;
    final locationText = request.location?.description;
    final peopleText = request.people != null
        ? 'search_result.passenger'.tr(context, translationParams: {'value': request.people.toString()})
        : null;
    final filtersText = [locationText, peopleText].where((e) => e != null).join(', ');

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 8.0),
      child: ListTile(
        shape: RoundedRectangleBorder(
          side: BorderSide(color: greyColor, width: 1),
          borderRadius: BorderRadius.circular(8),
        ),
        leading: GestureDetector(
          child: Icon(Icons.arrow_back_ios, size: 16, color: greyColor),
          onTap: Navigator.of(context).pop,
        ),
        title: CustomText(
          request.date?.toHumanReadable(locale) ?? DateTime.now().toHumanReadable(locale),
          copyWith: TextStyle(
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
        subtitle: filtersText.isNotEmpty
            ? CustomText(
                isMultiline: false,
                filtersText,
                copyWith: TextStyle(
                  fontSize: 12,
                  color: greyTextColor,
                ),
              )
            : null,
        trailing: CustomText(
          'search_result.filter'.tr(context),
          isMultiline: false,
          copyWith: TextStyle(
            color: primaryColor,
            fontWeight: FontWeight.bold,
            fontSize: 14,
          ),
        ),
      ),
    );
  }
}
