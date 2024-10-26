import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/hyper_link.dart';
import 'package:click_and_fish/core/widgets/loader.dart';
import 'package:click_and_fish/features/signup/presentation/bloc/email_confirmation_bloc.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class EmailConfirmationView extends StatelessWidget {
  const EmailConfirmationView({super.key});

  static const routeName = '/mandatory-info/email-confirmation';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<EmailConfirmationBloc>()..add(PageLoaded()),
      child: BlocBuilder<EmailConfirmationBloc, EmailConfirmationState>(
        builder: (context, state) {
          if (state is EmailConfirmationShowingForm) {
            return Scaffold(
              appBar: AppBar(),
              body: Padding(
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
                    HyperLink(
                      'email_confirmation.resend'.tr(context),
                      isBold: true,
                    ),
                  ],
                ),
              ),
            );
          } else {
            return Center(child: Loader());
          }
        },
      ),
    );
  }
}
