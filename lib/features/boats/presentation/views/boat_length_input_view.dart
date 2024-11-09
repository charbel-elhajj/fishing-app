import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/loader.dart';
import 'package:click_and_fish/features/boats/domain/entities/boat_form_request.dart';
import 'package:click_and_fish/features/boats/presentation/bloc/boat_length_input_bloc.dart';
import 'package:click_and_fish/features/boats/presentation/views/motor_input_view.dart';
import 'package:click_and_fish/features/boats/presentation/widgets/boat_length_input_cta.dart';
import 'package:click_and_fish/features/boats/presentation/widgets/boat_length_input_form.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BoatLengthInputView extends StatelessWidget {
  BoatLengthInputView({super.key});

  static const routeName = '/boat-form/length';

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
        create: (context) => getIt<BoatLengthInputBloc>()..add(PageLoaded(request)),
        child: BlocListener<BoatLengthInputBloc, BoatLengthInputState>(
          listener: (context, state) {
            if (state is BoatLengthInputSuccess) {
              Navigator.pushNamed(context, MotorInputView.routeName, arguments: [state.request, source]);
            }
          },
          child: BlocBuilder<BoatLengthInputBloc, BoatLengthInputState>(
            buildWhen: (previous, current) {
              if (previous is BoatLengthInputInitial && current is BoatLengthInputInitial) {
                return false;
              }
              return previous != current;
            },
            builder: (context, state) {
              if (state is BoatLengthInputInitial) {
                return Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        'boat_length_input.title'.tr(context),
                        type: TextType.h1,
                      ),
                      const SizedBox(height: 16.0),
                      BoatLengthInputForm(
                        formKey: _formKey,
                        controller: _controller,
                      ),
                      Expanded(child: Container()),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 16.0),
                        child: BoatLengthInputCta(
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
