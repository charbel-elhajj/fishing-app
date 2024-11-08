import 'package:click_and_fish/core/widgets/image_upload_method_selector.dart';
import 'package:flutter/material.dart';

void showSelectionModal(
  BuildContext context,
  void Function() cameraCallback,
  void Function() galleryCallback,
) {
  showModalBottomSheet(
    context: context,
    showDragHandle: true,
    shape: RoundedRectangleBorder(
      borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
    ),
    builder: (_) => ImageUploadMethodSelector(
      cameraCallback: () {
        cameraCallback();
        Navigator.of(context).pop();
      },
      galleryCallback: () {
        galleryCallback();
        Navigator.of(context).pop();
      },
    ),
  );
}
