import 'package:fish_mate/core/style/colors.dart';
import 'package:fish_mate/core/utils/extensions.dart';
import 'package:fish_mate/core/utils/show_custom_date_picker.dart';
import 'package:fish_mate/core/widgets/custom_text.dart';
import 'package:fish_mate/core/widgets/number_selector_dialog.dart';
import 'package:fish_mate/features/trip_search/domain/entities/location.dart';
import 'package:fish_mate/features/trip_search/presentation/bloc/search_bloc.dart';
import 'package:fish_mate/features/trip_search/presentation/views/loaction_search_view.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:intl/intl.dart';

class SearchInput extends StatelessWidget {
  const SearchInput({super.key});

  @override
  Widget build(BuildContext context) {
    final divider = Divider(color: greyTextColor);
    final primaryColor = Theme.of(context).colorScheme.primary;

    return BlocBuilder<SearchBloc, SearchState>(
      builder: (context, state) {
        if (state is SearchFillingForm) {
          final locale = BlocProvider.of<SearchBloc>(context).locale;
          final peopleText = state.people?.toString() ?? 'search.people'.tr(context);
          final childrenText = state.children?.toString() ?? 'search.children'.tr(context);
          final dateText = _formatDateTime(state.date, locale) ?? 'search.date'.tr(context);
          final locationText = state.location?.description ?? 'search.date'.tr(context);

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
                      locationText,
                      isMultiline: false,
                      copyWith: TextStyle(
                        color: state.location == null ? greyTextColor : primaryColor,
                        fontWeight: state.location != null ? FontWeight.bold : null,
                      ),
                    ),
                    onTap: () async {
                      final result = await Navigator.of(context).pushNamed(LocationSearchView.routeName);
                      if (result is Location) {
                        BlocProvider.of<SearchBloc>(context).add(LocationSelected(result));
                      }
                    },
                  ),
                  divider,
                  ListTile(
                    iconColor: primaryColor,
                    leading: Icon(Icons.calendar_today_outlined),
                    title: CustomText(
                      dateText,
                      copyWith: TextStyle(
                        color: state.date == null ? greyTextColor : primaryColor,
                        fontWeight: state.date != null ? FontWeight.bold : null,
                      ),
                    ),
                    onTap: () => showCustomDatePicker(
                      context: context,
                      locale: locale,
                      onSelected: (value) => BlocProvider.of<SearchBloc>(context).add(DateSelected(value)),
                      initialDate: DateTime.now(),
                      firstDate: DateTime.now(),
                      initialEntryMode: DatePickerEntryMode.calendarOnly,
                    ),
                  ),
                  divider,
                  ListTile(
                    iconColor: primaryColor,
                    leading: Icon(Icons.people_outline),
                    title: CustomText(
                      peopleText,
                      copyWith: TextStyle(
                        color: state.people == null ? greyTextColor : primaryColor,
                        fontWeight: state.people != null ? FontWeight.bold : null,
                      ),
                    ),
                    onTap: () => showDialog(
                      context: context,
                      builder: (_) => NumberSelectorDialog(
                        callback: (value) => BlocProvider.of<SearchBloc>(context).add(PeopleSelected(value)),
                        title: 'search.dialog.people_title'.tr(context),
                        ctaText: 'search.dialog.people_cta'.tr(context),
                      ),
                    ),
                  ),
                  divider,
                  ListTile(
                    iconColor: primaryColor,
                    leading: Icon(Icons.child_care),
                    title: CustomText(
                      childrenText,
                      copyWith: TextStyle(
                        color: state.children == null ? greyTextColor : primaryColor,
                        fontWeight: state.children != null ? FontWeight.bold : null,
                      ),
                    ),
                    onTap: () => showDialog(
                      context: context,
                      builder: (_) => NumberSelectorDialog(
                        callback: (value) => BlocProvider.of<SearchBloc>(context).add(ChildrenSelected(value)),
                        title: 'search.dialog.children_title'.tr(context),
                        ctaText: 'search.dialog.children_cta'.tr(context),
                      ),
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
        return Container();
      },
    );
  }

  String? _formatDateTime(DateTime? date, Locale locale) {
    if (date == null) {
      return null;
    }

    final dateFormat = DateFormat.yMMMMEEEEd(locale.toString());
    final formattedDate = dateFormat.format(date);

    return formattedDate;
  }
}
