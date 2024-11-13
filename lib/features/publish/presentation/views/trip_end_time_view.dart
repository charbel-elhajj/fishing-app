import 'package:click_and_fish/core/entities/trip_request.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/custom_time_picker.dart';
import 'package:click_and_fish/core/widgets/generic_error_dialog.dart';
import 'package:click_and_fish/core/widgets/loader.dart';
import 'package:click_and_fish/features/publish/presentation/bloc/trip_end_time_bloc.dart';
import 'package:click_and_fish/features/publish/presentation/views/fishing_type_selection_view.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TripEndTimeView extends StatelessWidget {
  const TripEndTimeView({super.key});

  static const routeName = '/publish/trip-end';

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as List?;
    final request = args?[0] as TripRequest;
    final selectedDate = args?[1] as DateTime;
    final hour = args?[2] as int;
    final minute = args?[3] as int;

    return BlocProvider(
      create: (context) => getIt<TripEndTimeBloc>()..add(PageLoaded(request, selectedDate, hour, minute)),
      child: Scaffold(
        appBar: AppBar(),
        body: BlocListener<TripEndTimeBloc, TripEndTimeState>(
          listener: (context, state) {
            if (state is TimeSelectionSuccess) {
              Navigator.pushNamed(context, FishingTypeSelectionView.routeName, arguments: [
                state.request,
              ]);
            } else if (state is TimeSelectionError) {
              showDialog(
                context: context,
                builder: (_) => GenericErrorDialog(
                  bodyText: 'trip_end_time.error_dialog.message'.tr(context),
                  ctaText: 'trip_end_time.error_dialog.cta'.tr(context),
                  dismissCallback: Navigator.of(context).pop,
                ),
              );
            }
          },
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: BlocBuilder<TripEndTimeBloc, TripEndTimeState>(
              buildWhen: (previous, current) {
                if (previous == current) {
                  return false;
                }
                return !(previous is TripEndTimeInitial && current is TripEndTimeInitial);
              },
              builder: (context, state) {
                if (state is TripEndTimeInitial) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        'trip_end_time.title'.tr(context),
                        type: TextType.h1,
                      ),
                      const SizedBox(height: 32.0),
                      CustomText('trip_end_time.subtitle'.tr(context)),
                      const SizedBox(height: 64.0),
                      CustomTimePicker(
                        onHourChanged: (index) {
                          BlocProvider.of<TripEndTimeBloc>(context).add(TimeChanged(index, null));
                        },
                        onMinuteChanged: (index) {
                          BlocProvider.of<TripEndTimeBloc>(context).add(TimeChanged(null, index));
                        },
                        initialHour: state.hour,
                        initialMinute: state.minute,
                      ),
                      Expanded(child: Container()),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          onPressed: () => BlocProvider.of<TripEndTimeBloc>(context).add(TimeSelected()),
                          child: Text('trip_end_time.cta'.tr(context)),
                        ),
                      ),
                      const SizedBox(height: 16.0),
                    ],
                  );
                } else {
                  return Center(child: Loader());
                }
              },
            ),
          ),
        ),
      ),
    );
  }
}
