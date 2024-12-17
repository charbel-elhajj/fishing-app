import 'package:click_and_fish/core/entities/boat_type.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/utils/navigation_enums.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/generic_error_dialog.dart';
import 'package:click_and_fish/core/widgets/loader.dart';
import 'package:click_and_fish/features/boats/presentation/bloc/boat_type_selection_bloc.dart';
import 'package:click_and_fish/core/widgets/custom_selector.dart';
import 'package:click_and_fish/features/boats/presentation/views/brand_input_view.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BoatTypeSelectionView extends StatelessWidget {
  const BoatTypeSelectionView({super.key});

  static const routeName = '/boat-form/type';

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as List?;
    final source = args?[0] as BoatCreationSource? ?? BoatCreationSource.profile;

    return BlocProvider(
      create: (context) => getIt<BoatTypeSelectionBloc>()..add(PageLoaded()),
      child: Scaffold(
        appBar: AppBar(),
        body: BlocListener<BoatTypeSelectionBloc, BoatTypeSelectionState>(
          listener: (context, state) {
            if (state is BoatTypeSelectionSuccess) {
              Navigator.of(context).pushNamed(BrandInputView.routeName, arguments: [state.request, source]);
            }
            if (state is BoatTypeLoadError) {
              showDialog(
                context: context,
                builder: (_) => GenericErrorDialog(
                  bodyText: 'boat_type_selection.load_error'.tr(context),
                  ctaText: 'boat_type_selection.popup_cta'.tr(context),
                  dismissCallback: () {
                    int popCount = 0;
                    Navigator.of(context).popUntil((route) {
                      popCount++;
                      return popCount > 2;
                    });
                  },
                ),
                barrierDismissible: false,
              );
            }
          },
          child: BlocBuilder<BoatTypeSelectionBloc, BoatTypeSelectionState>(
            builder: (context, state) {
              if (state is BoatTypeSelectionChoosing) {
                return Padding(
                  padding: const EdgeInsets.all(16.0),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        'boat_type_selection.title'.tr(context),
                        type: TextType.h1,
                      ),
                      const SizedBox(height: 32.0),
                      Expanded(
                        child: CustomSelector<BoatType>(
                          onSelection: (value) => BlocProvider.of<BoatTypeSelectionBloc>(context).add(
                            BoatTypeSelected(value),
                          ),
                          display: (v) => 'boat_type.${v.translationKey}'.tr(context),
                          items: state.types,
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
