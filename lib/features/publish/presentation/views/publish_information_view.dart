import 'package:click_and_fish/core/cubits/redirection_cubit.dart';
import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_checkbox.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/generic_error_dialog.dart';
import 'package:click_and_fish/core/widgets/loader.dart';
import 'package:click_and_fish/features/publish/presentation/bloc/publish_information_bloc.dart';
import 'package:click_and_fish/features/publish/presentation/views/publish_feedback_view.dart';
import 'package:click_and_fish/features/publish/presentation/widgets/publish_information_cta.dart';
import 'package:click_and_fish/features/publish/presentation/widgets/safety_general_information.dart';
import 'package:click_and_fish/features/publish/presentation/widgets/safety_submit_information.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PublishInformationView extends StatelessWidget {
  const PublishInformationView({super.key});

  static const routeName = '/main/publish/info';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<PublishInformationBloc>(),
      child: Scaffold(
        floatingActionButtonLocation: FloatingActionButtonLocation.centerFloat,
        body: SafeArea(
          child: BlocListener<PublishInformationBloc, PublishInformationState>(
            listener: (context, state) {
              if (state is PublishSuccess) {
                BlocProvider.of<RedirectionCubit>(context).navigateTo(
                  PublishFeedbackView.routeName,
                  arguments: [state.tripId],
                );
              } else if (state is PublishFailure) {
                showDialog(
                  context: context,
                  builder: (context) => GenericErrorDialog(
                    bodyText: 'publish_info.error_dialog.content'.tr(context),
                    ctaText: 'publish_info.error_dialog.cta'.tr(context),
                    dismissCallback: Navigator.of(context).pop,
                  ),
                );
              }
            },
            child: BlocBuilder<PublishInformationBloc, PublishInformationState>(
              builder: (context, state) {
                if (state is PublishInformationInitial || state is TripSubmittable) {
                  final isSubmittable = state is TripSubmittable;
                  return Column(
                    children: [
                      Container(
                        width: double.infinity,
                        padding: EdgeInsets.symmetric(horizontal: 16.0, vertical: 32.0),
                        color: secondaryColor,
                        child: CustomText(
                          isSubmittable ? 'publish_info.submit_title'.tr(context) : 'publish_info.title'.tr(context),
                          type: TextType.h1,
                        ),
                      ),
                      Padding(
                        padding: EdgeInsets.all(16.0),
                        child: CustomText(
                          isSubmittable
                              ? 'publish_info.submit_subtitle'.tr(context)
                              : 'publish_info.subtitle'.tr(context),
                          type: TextType.h4,
                          copyWith: TextStyle(color: greyTextColor, fontWeight: FontWeight.bold),
                        ),
                      ),
                      Expanded(
                        child: isSubmittable ? SafetySubmitInformation() : SafetyGeneralInformation(),
                      ),
                      if (isSubmittable)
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
                      PublishInformationCta(isSubmittable: isSubmittable),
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
