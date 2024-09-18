import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/error_container.dart';
import 'package:click_and_fish/core/widgets/loader.dart';
import 'package:click_and_fish/features/trips/presentation/bloc/user_trips_bloc.dart';
import 'package:click_and_fish/features/trips/presentation/widgets/user_trips_list.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class UserTripsView extends StatelessWidget {
  const UserTripsView({super.key});

  static const routeName = '/main/user-trips';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<UserTripsBloc>()..add(PageLoaded()),
      child: BlocBuilder<UserTripsBloc, UserTripsState>(
        builder: (context, state) {
          return Scaffold(
            body: _buildBody(context, state),
          );
        },
      ),
    );
  }

  Widget _buildBody(BuildContext context, UserTripsState state) {
    if (state is UserTripsFailure) {
      return Center(
        child: ErrorContainer(errorMessage: 'user_trips.loading_error'.tr(context)),
      );
    } else if (state is UserTripsSuccess) {
      return UserTripsList(trips: state.trips);
    } else {
      return Center(child: Loader());
    }
  }
}
