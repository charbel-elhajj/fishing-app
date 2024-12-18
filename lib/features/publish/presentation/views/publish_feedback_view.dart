import 'dart:math';

import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/style/text_style.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/loader.dart';
import 'package:click_and_fish/features/publish/presentation/bloc/publish_feedback_bloc.dart';
import 'package:click_and_fish/features/publish/presentation/views/feedback_success_view.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:confetti/confetti.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class PublishFeedbackView extends StatelessWidget {
  PublishFeedbackView({super.key});

  static const routeName = '/publish/feedback';

  final controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as List?;
    final tripId = args?[0] as String;

    return BlocProvider(
      create: (context) => getIt<PublishFeedbackBloc>()..add(PageLoaded(tripId)),
      child: Scaffold(
        body: BlocListener<PublishFeedbackBloc, PublishFeedbackState>(
          listener: (context, state) {
            if (state is SubmitSuccess) {
              Navigator.of(context).pushReplacementNamed(FeedbackSuccessView.routeName);
            }
          },
          child: SafeArea(
            child: Padding(
              padding: const EdgeInsets.all(16.0),
              child: BlocBuilder<PublishFeedbackBloc, PublishFeedbackState>(
                builder: (context, state) {
                  if (state is PublishFeedbackInitial) {
                    return Stack(
                      children: [
                        Column(
                          children: [
                            CustomText(
                              'publish_feedback.title'.tr(context),
                              type: TextType.h1,
                            ),
                            const SizedBox(height: 32.0),
                            TextFormField(
                              controller: controller,
                              decoration: InputDecoration(
                                hintText: 'publish_feedback.hint'.tr(context),
                                hintStyle: bodyStyle.copyWith(color: greyColor),
                              ),
                              keyboardType: TextInputType.multiline,
                              maxLength: 300,
                              maxLines: 5,
                            ),
                            Expanded(child: Container()),
                            SizedBox(
                              width: double.infinity,
                              child: OutlinedButton(
                                onPressed: () {
                                  BlocProvider.of<PublishFeedbackBloc>(context).add(FeedbackSubmitted(controller.text));
                                },
                                child: Text('publish_feedback.send_cta'.tr(context)),
                              ),
                            ),
                            const SizedBox(height: 16.0),
                            SizedBox(
                              width: double.infinity,
                              child: TextButton(
                                onPressed: Navigator.of(context).pop,
                                child: Text('publish_feedback.skip_cta'.tr(context)),
                              ),
                            ),
                            const SizedBox(height: 16.0),
                          ],
                        ),
                        if (state is ConfettiPlaying) ...[
                          Align(
                            alignment: Alignment.topCenter,
                            child: ConfettiWidget(
                              confettiController: state.confettiController,
                              blastDirectionality: BlastDirectionality.explosive,
                              blastDirection: pi / 2,
                              maxBlastForce: 3,
                              minBlastForce: 2,
                              emissionFrequency: 0.5,
                              numberOfParticles: 10,
                            ),
                          ),
                        ]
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
