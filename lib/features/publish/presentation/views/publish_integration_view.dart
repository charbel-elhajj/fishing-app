import 'package:click_and_fish/core/cubits/redirection_cubit.dart';
import 'package:click_and_fish/core/widgets/loader.dart';
import 'package:click_and_fish/features/publish/presentation/bloc/publish_integration_bloc.dart';
import 'package:click_and_fish/features/publish/presentation/views/boat_selection_view.dart';
import 'package:click_and_fish/features/publish/presentation/views/publish_mandatory_information_view.dart';
import 'package:click_and_fish/features/publish/presentation/views/publish_optional_information_view.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PublishIntegrationView extends StatelessWidget {
  const PublishIntegrationView({super.key});

  static const routeName = '/main/publish/integration';

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: BlocProvider(
        create: (context) => getIt<PublishIntegrationBloc>()..add(PageLoaded()),
        child: BlocListener<PublishIntegrationBloc, PublishIntegrationState>(
          listener: (context, state) {
            if (state is TransitioningToMandatoryInformationForm) {
              Navigator.pushReplacementNamed(context, PublishMandatoryInformationView.routeName);
            } else if (state is TransitioningToOptionalInformationForm) {
              Navigator.pushReplacementNamed(context, PublishOptionalInformationView.routeName);
            } else if (state is TransitioningToBankInformationForm) {
            } else if (state is TransitioningToPublishInformation) {
              BlocProvider.of<RedirectionCubit>(context).navigateTo(BoatSelectionView.routeName);
            }
          },
          child: Center(child: Loader()),
        ),
      ),
    );
  }
}
