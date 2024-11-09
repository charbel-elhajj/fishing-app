import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/utils/constants.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/utils/navigation_enums.dart';
import 'package:click_and_fish/core/widgets/custom_checkbox.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/linked_checkbox.dart';
import 'package:click_and_fish/features/signup/presentation/bloc/agreements_bloc.dart';
import 'package:click_and_fish/features/signup/presentation/views/phone_number_view.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class AgreementsView extends StatelessWidget {
  const AgreementsView({super.key});

  static const routeName = '/connection/agreements';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<AgreementsBloc>(),
      child: BlocListener<AgreementsBloc, AgreementsState>(
        listener: (context, state) {
          if (state is Transitionning) {
            Navigator.of(context).pushNamed(PhoneNumberView.routeName, arguments: [PhoneNumberInputSource.signup]);
          }
        },
        child: Scaffold(
          appBar: AppBar(),
          body: Padding(
            padding: const EdgeInsets.all(16.0),
            child: BlocBuilder<AgreementsBloc, AgreementsState>(
              builder: (context, state) {
                return Column(
                  mainAxisAlignment: MainAxisAlignment.spaceBetween,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    CustomText(
                      'agreements.title'.tr(context),
                      type: TextType.h1,
                    ),
                    SizedBox(height: 12.0),
                    LinkedCheckbox(
                      text: 'agreements.i_have_read_and_accept'.tr(context),
                      linkText: 'agreements.conditions_of_use'.tr(context),
                      url: cguUrl,
                      isError: state is AgreementsMissing ? !state.checkedConditions : false,
                      onChanged: (value) => BlocProvider.of<AgreementsBloc>(context).add(
                        ConditionsAgreementToggled(value: value),
                      ),
                    ),
                    LinkedCheckbox(
                      text: 'agreements.i_have_read_and_accept'.tr(context),
                      linkText: 'agreements.personal_data_processing'.tr(context),
                      url: privacyPolicyUrl,
                      isError: state is AgreementsMissing ? !state.checkedPrivacyPolicy : false,
                      onChanged: (value) => BlocProvider.of<AgreementsBloc>(context).add(
                        PrivacyPolicyToggled(value: value),
                      ),
                    ),
                    CustomCheckbox(
                      child: CustomText('agreements.news_letter_text'.tr(context)),
                      onChanged: (value) =>
                          BlocProvider.of<AgreementsBloc>(context).add(NewsletterToggled(value: value)),
                    ),
                    SizedBox(height: 8.0),
                    CustomText(
                      'agreements.disclaimer'.tr(context),
                      copyWith: TextStyle(color: greyTextColor),
                    ),
                    Expanded(child: Container()),
                    Padding(
                      padding: const EdgeInsets.only(bottom: 16.0),
                      child: SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          onPressed: () => BlocProvider.of<AgreementsBloc>(context).add(FormSubmitted()),
                          child: Text('agreements.cta'.tr(context)),
                        ),
                      ),
                    ),
                  ],
                );
              },
            ),
          ),
        ),
      ),
    );
  }
}
