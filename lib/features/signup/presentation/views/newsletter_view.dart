import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_checkbox.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/features/signup/presentation/bloc/newsletter_bloc.dart';
import 'package:click_and_fish/features/signup/presentation/views/phone_number_view.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NewsletterView extends StatelessWidget {
  const NewsletterView({super.key});

  static const routeName = '/connection/newsletter';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<NewsletterBloc>(),
      child: Scaffold(
        appBar: AppBar(),
        body: Padding(
          padding: const EdgeInsets.all(16.0),
          child: BlocBuilder<NewsletterBloc, NewsletterState>(
            builder: (context, state) {
              return Column(
                mainAxisAlignment: MainAxisAlignment.spaceBetween,
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  CustomText(
                    'newsletter.title'.tr(context),
                    type: TextType.h1,
                  ),
                  SizedBox(height: 12.0),
                  CustomCheckbox(
                    child: CustomText('newsletter.news_letter_text'.tr(context)),
                    onChanged: (value) => BlocProvider.of<NewsletterBloc>(context).add(NewsletterToggled(value: value)),
                  ),
                  SizedBox(height: 8.0),
                  CustomText(
                    'newsletter.disclaimer'.tr(context),
                    copyWith: TextStyle(color: greyTextColor),
                  ),
                  Expanded(child: Container()),
                  Padding(
                    padding: const EdgeInsets.only(bottom: 16.0),
                    child: SizedBox(
                      width: double.infinity,
                      child: OutlinedButton(
                        onPressed: () {
                          BlocProvider.of<NewsletterBloc>(context).add(FormSubmitted());
                          Navigator.of(context).pushNamed(PhoneNumberView.routeName);
                        },
                        child: Text('newsletter.cta'.tr(context)),
                      ),
                    ),
                  ),
                ],
              );
            },
          ),
        ),
      ),
    );
  }
}
