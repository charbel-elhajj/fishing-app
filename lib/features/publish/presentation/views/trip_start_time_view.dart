import 'package:click_and_fish/core/entities/trip_request.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/custom_time_picker.dart';
import 'package:click_and_fish/core/widgets/loader.dart';
import 'package:click_and_fish/features/publish/presentation/bloc/trip_start_time_bloc.dart';
import 'package:click_and_fish/features/publish/presentation/views/trip_end_time_view.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class TripStartTimeView extends StatelessWidget {
  const TripStartTimeView({super.key});

  static const routeName = '/publish/trip-start';

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as List?;
    final request = args?[0] as TripRequest;
    final selectedDate = args?[1] as DateTime;

    return BlocProvider(
      create: (context) => getIt<TripStartTimeBloc>()..add(PageLoaded(request, selectedDate)),
      child: Scaffold(
        appBar: AppBar(),
        body: BlocListener<TripStartTimeBloc, TripStartTimeState>(
          listener: (context, state) {
            if (state is TimeSelectionSuccess) {
              Navigator.pushNamed(context, TripEndTimeView.routeName, arguments: [
                state.request,
                state.selectedDate,
                state.hour,
                state.minute,
              ]);
            }
          },
          child: Padding(
            padding: EdgeInsets.all(16.0),
            child: BlocBuilder<TripStartTimeBloc, TripStartTimeState>(
              buildWhen: (previous, current) {
                if (previous == current) {
                  return false;
                }
                return !(previous is TripStartTimeInitial && current is TripStartTimeInitial);
              },
              builder: (context, state) {
                if (state is TripStartTimeInitial) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        'trip_start_time.title'.tr(context),
                        type: TextType.h1,
                      ),
                      const SizedBox(height: 32.0),
                      CustomText('trip_start_time.subtitle'.tr(context)),
                      const SizedBox(height: 64.0),
                      CustomTimePicker(
                        onHourChanged: (index) {
                          BlocProvider.of<TripStartTimeBloc>(context).add(TimeChanged(index, null));
                        },
                        onMinuteChanged: (index) {
                          BlocProvider.of<TripStartTimeBloc>(context).add(TimeChanged(null, index));
                        },
                        initialHour: state.hour,
                        initialMinute: state.minute,
                      ),
                      Expanded(child: Container()),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          onPressed: () => BlocProvider.of<TripStartTimeBloc>(context).add(TimeSelected()),
                          child: Text('trip_start_time.cta'.tr(context)),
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
