import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/loader.dart';
import 'package:click_and_fish/features/boats/domain/entities/boat_form_request.dart';
import 'package:click_and_fish/features/boats/presentation/bloc/brand_input_bloc.dart';
import 'package:click_and_fish/features/boats/presentation/views/boat_year_input_view.dart';
import 'package:click_and_fish/features/boats/presentation/widgets/brand_input_cta.dart';
import 'package:click_and_fish/features/boats/presentation/widgets/brand_input_form.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BrandInputView extends StatelessWidget {
  BrandInputView({super.key});

  static const routeName = '/boat-form/brand';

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
        create: (context) => getIt<BrandInputBloc>()..add(PageLoaded(request)),
        child: BlocListener<BrandInputBloc, BrandInputState>(
          listener: (context, state) {
            if (state is BrandInputSuccess) {
              Navigator.pushNamed(context, BoatYearInputView.routeName, arguments: [state.request, source]);
            }
          },
          child: BlocBuilder<BrandInputBloc, BrandInputState>(
            buildWhen: (previous, current) {
              if (previous is BrandInputInitial && current is BrandInputInitial) {
                return false;
              }
              return previous != current;
            },
            builder: (context, state) {
              if (state is BrandInputInitial) {
                return Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        'boat_brand_input.title'.tr(context),
                        type: TextType.h1,
                      ),
                      const SizedBox(height: 16.0),
                      BrandInputForm(
                        formKey: _formKey,
                        controller: _controller,
                      ),
                      Expanded(child: Container()),
                      Padding(
                        padding: const EdgeInsets.only(bottom: 16.0),
                        child: BrandInputCta(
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
