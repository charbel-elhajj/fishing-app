import 'package:click_and_fish/core/style/colors.dart';
import 'package:flutter/material.dart';

import 'custom_text.dart';

class Rating extends StatelessWidget {
  const Rating({required this.rating, super.key});

  final double rating;

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        ..._stars,
        SizedBox(width: 4.0),
        CustomText('$_roundedRating/5', copyWith: TextStyle(color: greyTextColor, fontSize: 14.0)),
      ],
    );
  }

  double get _roundedRating => (rating * 10).floor() / 10;
  int get _integerPart => _roundedRating.toInt();
  double get _decimalPart => _roundedRating - _integerPart;
  int get _fullStars => _integerPart + (_decimalPart > 0.61 ? 1 : 0);
  int get _halfStars => (_decimalPart >= 0.39 && _decimalPart <= 0.61) ? 1 : 0;
  int get _emptyStars => 5 - _fullStars - _halfStars;
  List<Widget> get _stars => [
        ...List.generate(_fullStars, (_) => Icon(Icons.star, color: ratingColor, size: 16.0)),
        ...List.generate(_halfStars, (_) => Icon(Icons.star_half, color: ratingColor, size: 16.0)),
        ...List.generate(_emptyStars, (_) => Icon(Icons.star_border, color: ratingColor, size: 16.0)),
      ];
}
