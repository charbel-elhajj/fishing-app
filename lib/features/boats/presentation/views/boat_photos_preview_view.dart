import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/action_dialod.dart';
import 'package:click_and_fish/core/widgets/custom_carousel.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/loader.dart';
import 'package:click_and_fish/features/boats/domain/entities/boat_form_request.dart';
import 'package:click_and_fish/features/boats/presentation/bloc/boat_photos_preview_bloc.dart';
import 'package:click_and_fish/features/boats/presentation/views/boat_creation_integration_view.dart';
import 'package:click_and_fish/features/boats/presentation/views/boat_photos_input_view.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BoatPhotosPreviewView extends StatelessWidget {
  const BoatPhotosPreviewView({super.key});

  static const routeName = '/boat-form/photos/preview';

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as List?;
    final request = args?[0] as BoatFormRequest;
    final source = args?[1];

    return Scaffold(
      appBar: AppBar(),
      body: BlocProvider(
        create: (context) => getIt<BoatPhotosPreviewBloc>()..add(PageLoaded(request)),
        child: BlocListener<BoatPhotosPreviewBloc, BoatPhotosPreviewState>(
          listener: (context, state) {
            if (state is DisplayingDeleteDialog) {
              _showDeletionDialog(context);
            } else if (state is DisplayingImages && state.images.isEmpty) {
              Navigator.of(context).popAndPushNamed(BoatPhotosInputView.routeName, arguments: [state.request, source]);
            }
          },
          child: BlocBuilder<BoatPhotosPreviewBloc, BoatPhotosPreviewState>(
            builder: (context, state) {
              if (state is DisplayingImages) {
                return Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: CustomText(
                        'boat_photos_preview.title'.tr(context),
                        type: TextType.h1,
                      ),
                    ),
                    const SizedBox(height: 32.0),
                    CustomCarousel(
                      images: state.images,
                      deleteCallback: (i) => BlocProvider.of<BoatPhotosPreviewBloc>(context).add(DeleteButtonPushed(i)),
                    ),
                    Expanded(child: Container()),
                    Padding(
                      padding: const EdgeInsets.all(16.0),
                      child: SizedBox(
                        width: double.infinity,
                        child: OutlinedButton(
                          onPressed: () {
                            Navigator.of(context).pushNamed(
                              BoatCreationIntegrationView.routeName,
                              arguments: [state.request, source],
                            );
                          },
                          child: Text('boat_photos_preview.cta'.tr(context)),
                        ),
                      ),
                    ),
                    const SizedBox(height: 16.0),
                  ],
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

  void _showDeletionDialog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => ActionDialod(
        title: 'boat_photos_preview.delete.title'.tr(context),
        mainCta: 'boat_photos_preview.delete.main_cta'.tr(context),
        mainCallback: () {
          BlocProvider.of<BoatPhotosPreviewBloc>(context).add(DeleteCanceled());
          Navigator.of(context).pop();
        },
        icon: Icon(
          Icons.image_outlined,
          size: 52,
          color: primaryColor,
        ),
        secondaryCta: 'boat_photos_preview.delete.secondary_cta'.tr(context),
        secondaryCallback: () {
          BlocProvider.of<BoatPhotosPreviewBloc>(context).add(DeleteConfirmed());
          Navigator.of(context).pop();
        },
      ),
      barrierDismissible: false,
    );
  }
}
