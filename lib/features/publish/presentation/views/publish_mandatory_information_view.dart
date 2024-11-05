import 'package:click_and_fish/core/cubits/redirection_cubit.dart';
import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/information_list_tile.dart';
import 'package:click_and_fish/core/widgets/loader.dart';
import 'package:click_and_fish/features/publish/presentation/bloc/publish_mandatory_information_bloc.dart';
import 'package:click_and_fish/features/publish/presentation/views/publish_integration_view.dart';
import 'package:click_and_fish/features/signup/presentation/views/mandatory_information_integration_view.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PublishMandatoryInformationView extends StatelessWidget {
  const PublishMandatoryInformationView({super.key});

  static const routeName = '/main/publish/mandatory-information';

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: BlocProvider(
          create: (context) => getIt<PublishMandatoryInformationBloc>()..add(PageLoaded()),
          child: BlocListener<PublishMandatoryInformationBloc, PublishMandatoryInformationState>(
            listener: (context, state) {
              if (state is TransitionningToIntegrationView) {
                Navigator.of(context).pushReplacementNamed(PublishIntegrationView.routeName);
              }
            },
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: BlocBuilder<PublishMandatoryInformationBloc, PublishMandatoryInformationState>(
                builder: (context, state) {
                  if (state is DisplayingMissingInformation) {
                    return Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          'mandatory_info.title'.tr(context),
                          type: TextType.h1,
                        ),
                        const SizedBox(height: 16.0),
                        CustomText(
                          'mandatory_info.subtitle'.tr(context),
                          copyWith: TextStyle(color: greyTextColor),
                        ),
                        const SizedBox(height: 32.0),
                        if (!state.emailVerified) ...[
                          InformationListTile(
                            icon: Icon(Icons.mark_email_unread_outlined, color: primaryColor, size: 32),
                            text: 'mandatory_info.email_verification'.tr(context),
                          ),
                          const SizedBox(height: 32.0),
                        ],
                        if (!state.hasPhone) ...[
                          InformationListTile(
                            icon: Icon(Icons.sms, color: primaryColor, size: 32),
                            text: 'mandatory_info.phone'.tr(context),
                          ),
                          const SizedBox(height: 32.0),
                        ],
                        if (!state.hasBoat) ...[
                          InformationListTile(
                            icon: Icon(Icons.water, color: primaryColor, size: 32),
                            text: 'mandatory_info.boat'.tr(context),
                          )
                        ],
                        Expanded(child: Container()),
                        SizedBox(
                          width: double.infinity,
                          child: OutlinedButton(
                            onPressed: () => BlocProvider.of<RedirectionCubit>(context).navigateTo(
                              MandatoryInformationIntegrationView.routeName,
                              onPop: (_) => BlocProvider.of<PublishMandatoryInformationBloc>(context).add(PageLoaded()),
                            ),
                            child: Text('mandatory_info.cta'.tr(context)),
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
      ),
    );
  }
}
