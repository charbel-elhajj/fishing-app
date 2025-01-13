import 'dart:async';

import 'package:click_and_fish/core/style/colors.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:dotted_border/dotted_border.dart';
import 'package:flutter/material.dart';

class UploadBox extends StatelessWidget {
  const UploadBox({
    required this.maxSize,
    required this.callback,
    super.key,
  });

  final int maxSize;
  final FutureOr<void> Function() callback;

  @override
  Widget build(BuildContext context) {
    final size = MediaQuery.of(context).size;
    final boxWidth = size.width - 128;

    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: [
        GestureDetector(
          onTap: callback,
          child: DottedBorder(
            color: lightGreyColor,
            radius: Radius.circular(12),
            dashPattern: [5, 5],
            padding: EdgeInsets.all(12.0),
            borderType: BorderType.RRect,
            child: SizedBox(
              width: boxWidth,
              child: Column(
                children: [
                  ClipOval(
                    child: Container(
                        padding: EdgeInsets.all(8.0),
                        color: lightBackgroundGreyColor,
                        child: Icon(
                          Icons.upload_file,
                          color: primaryColor,
                        )),
                  ),
                  const SizedBox(height: 12.0),
                  CustomText(
                    'upload_box.title'.tr(context),
                    type: TextType.h4,
                    copyWith: TextStyle(fontWeight: FontWeight.bold, color: primaryColor),
                  ),
                  CustomText('upload_box.subtitle'.tr(
                    context,
                    translationParams: {'size': maxSize.toString()},
                  )),
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
