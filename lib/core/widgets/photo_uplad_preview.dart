import 'dart:io';

import 'package:click_and_fish/core/entities/file_length.dart';
import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:ellipsized_text/ellipsized_text.dart';
import 'package:flutter/material.dart';

class PhotoUpladPreview extends StatelessWidget {
  const PhotoUpladPreview({
    required this.photo,
    required this.deleteCallback,
    super.key,
  });

  final File photo;
  final void Function() deleteCallback;

  @override
  Widget build(BuildContext context) {
    return ListTile(
      title: EllipsizedText(
        photo.path.split('/').last,
        style: Theme.of(context).textTheme.bodyLarge,
        type: EllipsisType.middle,
      ),
      shape: RoundedRectangleBorder(
        side: BorderSide(color: lightGreyColor),
        borderRadius: BorderRadius.circular(12),
      ),
      leading: Icon(Icons.file_present, color: greyColor),
      trailing: GestureDetector(
        child: Icon(
          Icons.delete,
          color: greyColor,
        ),
        onTap: deleteCallback,
      ),
      subtitle: FutureBuilder<int>(
        future: photo.length(),
        builder: (_, snapshot) {
          if (snapshot.hasData) {
            final subtitle = FileLength.formatBytes(snapshot.data!).tr(context);

            return CustomText(subtitle, copyWith: TextStyle(color: greyTextColor));
          } else {
            return CustomText('');
          }
        },
      ),
    );
  }
}
