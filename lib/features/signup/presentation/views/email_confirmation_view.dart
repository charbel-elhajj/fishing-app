import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/utils/navigation_enums.dart';
// import 'package:click_and_fish/core/utils/navigation_enums.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/loader.dart';
import 'package:click_and_fish/features/signup/presentation/bloc/email_confirmation_bloc.dart';
import 'package:click_and_fish/features/signup/presentation/views/mandatory_information_integration_view.dart';
import 'package:click_and_fish/features/signup/presentation/widgets/resend_email_link.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EmailConfirmationView extends StatelessWidget {
  const EmailConfirmationView({super.key});

  static const routeName = '/mandatory-info/email-confirmation';

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as List?;
    final source = args?[0] as EmailConfirmationSource? ?? EmailConfirmationSource.profile;

    return BlocProvider(
      create: (context) => getIt<EmailConfirmationBloc>()..add(PageLoaded()),
      child: Scaffold(
        appBar: AppBar(),
        body: BlocListener<EmailConfirmationBloc, EmailConfirmationState>(
          listener: (context, state) {
            if (state is EmailConfirmed) {
              switch (source) {
                case EmailConfirmationSource.mandatoryInfo:
                  Navigator.of(context).pop();
                  Navigator.of(context).pushReplacementNamed(MandatoryInformationIntegrationView.routeName);
                case EmailConfirmationSource.profile:
                  Navigator.of(context).pop();
                  Navigator.of(context).pop();
              }
            }
          },
          child: BlocBuilder<EmailConfirmationBloc, EmailConfirmationState>(
            builder: (context, state) {
              if (state is EmailConfirmationShowingForm) {
                return Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        'email_confirmation.title'.tr(context),
                        type: TextType.h1,
                      ),
                      const SizedBox(height: 16.0),
                      CustomText(
                        'email_confirmation.description'.tr(
                          context,
                          translationParams: {'email': state.email ?? '***@***.**'},
                        ),
                        copyWith: TextStyle(color: greyTextColor),
                      ),
                      const SizedBox(height: 16.0),
                      ResendEmailLink(hasError: state.hasError, alreadySent: state.alreadySent),
                      Expanded(child: Container()),
                      SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          onPressed: () => BlocProvider.of<EmailConfirmationBloc>(context).add(ButtonPushed()),
                          child: Text('email_confirmation.cta'.tr(context)),
                        ),
                      ),
                      const SizedBox(height: 16.0),
                    ],
                  ),
                );
              }
              return Center(child: Loader());
            },
          ),
        ),
      ),
    );
  }
}
