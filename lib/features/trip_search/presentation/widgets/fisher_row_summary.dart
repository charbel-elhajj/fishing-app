import 'package:click_and_fish/core/entities/fisher.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:click_and_fish/core/widgets/level_tag.dart';
import 'package:click_and_fish/core/widgets/rating.dart';
import 'package:flutter/material.dart';

class FisherRowSummary extends StatelessWidget {
  const FisherRowSummary({required this.fisher, super.key});

  final Fisher fisher;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        CircleAvatar(backgroundImage: NetworkImage(fisher.imageUrl)),
        SizedBox(width: 10),
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            CustomText(
              fisher.fullName,
              copyWith: TextStyle(fontWeight: FontWeight.bold, fontSize: 16.0),
            ),
            Row(
              children: [
                LevelTag(level: fisher.level),
                SizedBox(width: 4.0),
                if (fisher.rating != null) Rating(rating: fisher.rating!),
              ],
            ),
          ],
        ),
      ],
    );
  }
}
