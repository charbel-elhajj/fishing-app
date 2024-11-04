import 'package:click_and_fish/core/utils/enums.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/generic_error_dialog.dart';
import 'package:click_and_fish/core/widgets/image_upload_method_selector.dart';
import 'package:click_and_fish/core/widgets/loader.dart';
import 'package:click_and_fish/core/widgets/upload_box.dart';
import 'package:click_and_fish/features/boats/domain/entities/boat_form_request.dart';
import 'package:click_and_fish/features/boats/presentation/bloc/boat_photos_input_bloc.dart';
import 'package:click_and_fish/features/boats/presentation/views/boat_creation_integration_view.dart';
import 'package:click_and_fish/features/boats/presentation/views/boat_photos_preview_view.dart';
import 'package:click_and_fish/features/boats/presentation/widgets/boat_photos_input_cta.dart';
import 'package:click_and_fish/features/boats/presentation/widgets/boat_photos_input_list.dart';
import 'package:click_and_fish/injection_manager.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class BoatPhotosInputView extends StatelessWidget {
  const BoatPhotosInputView({super.key});

  static const routeName = '/boat-form/photos';

  @override
  Widget build(BuildContext context) {
    final args = ModalRoute.of(context)!.settings.arguments as List?;
    final request = args?[0] as BoatFormRequest;

    return Scaffold(
      appBar: AppBar(),
      body: Padding(
        padding: const EdgeInsets.all(16.0),
        child: BlocProvider(
          create: (context) => getIt<BoatPhotosInputBloc>()..add(PageLoaded(request)),
          child: BlocListener<BoatPhotosInputBloc, BoatPhotosInputState>(
            listener: (context, state) {
              if (state is SelectingUpladMethod) {
                _showSelectionModal(context);
              } else if (state is UploadError) {
                _showUploadErrorDIalog(context);
              } else if (state is Skipping) {
                Navigator.of(context).pushNamed(BoatCreationIntegrationView.routeName, arguments: [request]);
              } else if (state is TransitioningToPreview) {
                Navigator.of(context).pushReplacementNamed(BoatPhotosPreviewView.routeName, arguments: [state.request]);
              }
            },
            child: BlocBuilder<BoatPhotosInputBloc, BoatPhotosInputState>(
              builder: (context, state) {
                if (state is AddingPhotos) {
                  return Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      CustomText(
                        'boat_photos_input.title'.tr(context),
                        type: TextType.h1,
                      ),
                      const SizedBox(height: 32.0),
                      if (!state.hasReachedLimit) ...[
                        UploadBox(
                          maxSize: 25,
                          callback: () => BlocProvider.of<BoatPhotosInputBloc>(context).add(UploadBoxPressed()),
                        ),
                        const SizedBox(height: 16.0),
                      ],
                      Expanded(child: BoatPhotosInputList(photos: state.photos)),
                      const SizedBox(height: 32.0),
                      BoatPhotosInputCta(state: state),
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
      ),
    );
  }

  void _showUploadErrorDIalog(BuildContext context) {
    showDialog(
      context: context,
      builder: (_) => GenericErrorDialog(
        bodyText: 'boat_photos_input.load_error'.tr(context),
        ctaText: 'boat_photos_input.popup_cta'.tr(context),
        dismissCallback: Navigator.of(context).pop,
      ),
    );
  }

  void _showSelectionModal(BuildContext context) {
    showModalBottomSheet(
      context: context,
      showDragHandle: true,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      builder: (_) => ImageUploadMethodSelector(
        cameraCallback: () {
          BlocProvider.of<BoatPhotosInputBloc>(context).add(UploadMethodSelected(ImageUploadMethod.camera));
          Navigator.of(context).pop();
        },
        galleryCallback: () {
          BlocProvider.of<BoatPhotosInputBloc>(context).add(UploadMethodSelected(ImageUploadMethod.gallery));
          Navigator.of(context).pop();
        },
      ),
    );
  }
}
