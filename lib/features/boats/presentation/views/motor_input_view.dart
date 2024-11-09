import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/loader.dart';
import 'package:click_and_fish/features/boats/domain/entities/boat_form_request.dart';
import 'package:click_and_fish/features/boats/presentation/bloc/motor_input_bloc.dart';
import 'package:click_and_fish/features/boats/presentation/views/boat_seats_input_view.dart';
import 'package:click_and_fish/features/boats/presentation/widgets/motor_input_cta.dart';
import 'package:click_and_fish/features/boats/presentation/widgets/motor_input_form.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class MotorInputView extends StatelessWidget {
  MotorInputView({super.key});

  static const routeName = '/boat-form/motor';

  final _formKey = GlobalKey<FormState>();
  final _controller = TextEditingController();

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as List?;
    final request = args?[0] as BoatFormRequest;
    final source = args?[1];

    return Scaffold(
      appBar: AppBar(),
      body: BlocProvider(
        create: (context) => getIt<MotorInputBloc>()..add(PageLoaded(request)),
        child: BlocListener<MotorInputBloc, MotorInputState>(
          listener: (context, state) {
            if (state is MotorInputSuccess) {
              Navigator.pushNamed(context, BoatSeatsInputView.routeName, arguments: [state.request, source]);
            }
          },
          child: BlocBuilder<MotorInputBloc, MotorInputState>(
            buildWhen: (previous, current) {
              if (previous is MotorInputInitial && current is MotorInputInitial) {
                return false;
              }
              return previous != current;
            },
            builder: (context, state) {
              if (state is MotorInputInitial) {
                return Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        'boat_motor_input.title'.tr(context),
                        type: TextType.h1,
                      ),
                      const SizedBox(height: 16.0),
                      MotorInputForm(
                        formKey: _formKey,
                        controller: _controller,
                      ),
                      Expanded(child: Container()),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 16.0),
                        child: MotorInputCta(
                          formKey: _formKey,
                          controller: _controller,
                        ),
                      ),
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
    );
  }
}
