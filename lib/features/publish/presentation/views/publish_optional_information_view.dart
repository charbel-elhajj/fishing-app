import 'package:click_and_fish/core/cubits/redirection_cubit.dart';
import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/information_list_tile.dart';
import 'package:click_and_fish/core/widgets/loader.dart';
import 'package:click_and_fish/features/profile/presentation/views/optional_information_integration_view.dart';
import 'package:click_and_fish/features/publish/presentation/bloc/publish_optional_information_bloc.dart';
import 'package:click_and_fish/features/publish/presentation/views/publish_integration_view.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PublishOptionalInformationView extends StatelessWidget {
  const PublishOptionalInformationView({super.key});

  static const routeName = '/main/publish/optional-information';

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: Scaffold(
        body: BlocProvider(
          create: (context) => getIt<PublishOptionalInformationBloc>()..add(PageLoaded()),
          child: BlocListener<PublishOptionalInformationBloc, PublishOptionalInformationState>(
            listener: (context, state) {
              if (state is TransitioningToIntegrationView) {
                Navigator.of(context).pushReplacementNamed(PublishIntegrationView.routeName);
              }
            },
            child: BlocBuilder<PublishOptionalInformationBloc, PublishOptionalInformationState>(
              builder: (context, state) {
                if (state is DisplayingMissingInformation) {
                  return Padding(
                    padding: const EdgeInsets.all(16.0),
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        CustomText(
                          'optional_info.title'.tr(context),
                          type: TextType.h1,
                        ),
                        const SizedBox(height: 16.0),
                        CustomText(
                          'optional_info.subtitle'.tr(context),
                          copyWith: TextStyle(color: greyTextColor),
                        ),
                        const SizedBox(height: 32.0),
                        if (!state.hasPhoto) ...[
                          InformationListTile(
                            icon: Icon(Icons.account_circle_outlined, color: primaryColor, size: 32),
                            text: 'optional_info.profile_picture'.tr(context),
                          ),
                          const SizedBox(height: 32.0),
                        ],
                        if (!state.isVerified) ...[
                          InformationListTile(
                            icon: Icon(Icons.badge, color: primaryColor, size: 32),
                            text: 'optional_info.profile_verification'.tr(context),
                          ),
                          const SizedBox(height: 32.0),
                        ],
                        Expanded(child: Container()),
                        SizedBox(
                          width: double.infinity,
                          child: OutlinedButton(
                            onPressed: () => BlocProvider.of<RedirectionCubit>(context).navigateTo(
                              OptionalInformationIntegrationView.routeName,
                              onPop: (_) => BlocProvider.of<PublishOptionalInformationBloc>(context).add(PageLoaded()),
                            ),
                            child: Text('optional_info.cta'.tr(context)),
                          ),
                        ),
                        const SizedBox(height: 16.0),
                        SizedBox(
                          width: double.infinity,
                          child: TextButton(
                            onPressed: () => Navigator.pushReplacementNamed(context, PublishIntegrationView.routeName),
                            child: Text('optional_info.skip'.tr(context)),
                          ),
                        ),
                        const SizedBox(height: 16.0),
                      ],
                    ),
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
