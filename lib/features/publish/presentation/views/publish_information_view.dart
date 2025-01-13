import 'package:click_and_fish/core/entities/trip_request.dart';
import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_checkbox.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/generic_error_dialog.dart';
import 'package:click_and_fish/core/widgets/loader.dart';
import 'package:click_and_fish/features/publish/presentation/bloc/publish_information_bloc.dart';
import 'package:click_and_fish/features/publish/presentation/views/publish_feedback_view.dart';
import 'package:click_and_fish/features/publish/presentation/widgets/publish_information_cta.dart';
import 'package:click_and_fish/features/publish/presentation/widgets/safety_submit_information.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PublishInformationView extends StatelessWidget {
  const PublishInformationView({super.key});

  static const routeName = '/main/publish/info';

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as List?;
    final request = args?[0] as TripRequest;

    return BlocProvider(
      create: (context) => getIt<PublishInformationBloc>()..add(TripReceived(request)),
      child: Scaffold(
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        body: SafeArea(
          child: BlocListener<PublishInformationBloc, PublishInformationState>(
            listener: (context, state) {
              if (state is PublishSuccess) {
                Navigator.of(context).pushReplacementNamed(
                  PublishFeedbackView.routeName,
                  arguments: [state.tripId],
                );
              } else if (state is PublishFailure) {
                showDialog(
                  context: context,
                  builder: (context) => GenericErrorDialog(
                    bodyText: 'publish_info.error_dialog.content'.tr(context),
                    ctaText: 'publish_info.error_dialog.cta'.tr(context),
                    dismissCallback: () {
                      Navigator.of(context).pop();
                      Navigator.of(context).pop();
                    },
                  ),
                );
              }
            },
            child: BlocBuilder<PublishInformationBloc, PublishInformationState>(
              builder: (context, state) {
                if (state is TripSubmittable) {
                  return Column(
                    children: [
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 32.0),
                        color: secondaryColor,
                        child: CustomText(
                          'publish_info.submit_title'.tr(context),
                          type: TextType.h1,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(16.0),
                        child: CustomText(
                          'publish_info.submit_subtitle'.tr(context),
                          type: TextType.h4,
                          copyWith: TextStyle(color: greyTextColor, fontWeight: FontWeight.bold),
                        ),
                      ),
                      Expanded(
                        child: SafetySubmitInformation(),
                      ),
                      Padding(
                        padding: EdgeInsets.all(16.0),
                        child: CustomCheckbox(
                          child: CustomText('publish_info.conditions'.tr(context)),
                          isError: state.hasError,
                          onChanged: (value) {
                            BlocProvider.of<PublishInformationBloc>(context).add(ConditionsChecked(value));
                          },
                        ),
                      ),
                      const PublishInformationCta(),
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
