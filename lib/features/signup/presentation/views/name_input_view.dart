import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/features/signup/presentation/bloc/name_input_bloc.dart';
import 'package:click_and_fish/features/signup/presentation/views/birth_date_view.dart';
import 'package:click_and_fish/features/signup/presentation/widgets/name_input_cta.dart';
import 'package:click_and_fish/features/signup/presentation/widgets/name_input_form.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class NameInputView extends StatelessWidget {
  NameInputView({super.key});

  final _formKey = GlobalKey<FormState>();
  final _firstNameController = TextEditingController();
  final _lastNameController = TextEditingController();

  static const routeName = '/connection/name-input';

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (context) => getIt<NameInputBloc>(),
      child: Builder(builder: (context) {
        _firstNameController.text = BlocProvider.of<NameInputBloc>(context).initialFirstName;
        _lastNameController.text = BlocProvider.of<NameInputBloc>(context).initialLastName;

        return Scaffold(
          appBar: AppBar(),
          body: BlocListener<NameInputBloc, NameInputState>(
            listener: (context, state) {
              if (state is NameInputSuccess) {
                Navigator.of(context).pushNamed(BirthDateView.routeName);
              }
            },
            child: BlocBuilder<NameInputBloc, NameInputState>(
              builder: (context, state) {
                return Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        'name_input.title'.tr(context),
                        type: TextType.h1,
                      ),
                      const SizedBox(height: 16.0),
                      NameInputForm(
                        state: state,
                        formKey: _formKey,
                        firstNameController: _firstNameController,
                        lastNameController: _lastNameController,
                      ),
                      Expanded(child: Container()),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 16.0),
                        child: NameInputCta(
                          formKey: _formKey,
                          firstNameController: _firstNameController,
                          lastNameController: _lastNameController,
                        ),
                      ),
                    ],
                  ),
                );
              },
            ),
          ),
        );
      }),
    );
  }
}
