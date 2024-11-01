import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class ImageUploadMethodSelector extends StatelessWidget {
  const ImageUploadMethodSelector({
    required this.cameraCallback,
    required this.galleryCallback,
    super.key,
  });

  final void Function() cameraCallback;
  final void Function() galleryCallback;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          ListTile(
            leading: Icon(Icons.camera_alt),
            title: CustomText('upload_method.camera'.tr(context)),
            onTap: cameraCallback,
          ),
          ListTile(
            leading: Icon(Icons.photo_library),
            title: CustomText('upload_method.gallery'.tr(context)),
            onTap: galleryCallback,
          ),
          SizedBox(height: 8),
        ],
      ),
    );
  }
}
