import 'package:enum_to_string/enum_to_string.dart';
import 'package:click_and_fish/core/utils/enums.dart';
import 'package:click_and_fish/core/utils/extensions.dart';
import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class LevelTag extends StatelessWidget {
  const LevelTag({required this.level, super.key});

  final Levels level;

  @override
  Widget build(BuildContext context) {
    return Wrap(
      children: [
        Container(
          padding: EdgeInsets.symmetric(horizontal: 6.0, vertical: 2.0),
          decoration: BoxDecoration(color: _backgroundColor, borderRadius: BorderRadius.circular(12.0)),
          child: CustomText(
            'level_tag.$_translationKey'.tr(context),
            copyWith: TextStyle(color: _foregroundColor, fontSize: 12.0),
          ),
        ),
      ],
    );
  }

  Color get _backgroundColor => switch (level) {
        Levels.beginner => Color(0xFFF5CCD3),
        Levels.intermediate => Color(0xFFFFF6ED),
        Levels.advanced => Color(0xFFB7D7FF),
        Levels.professional => Color(0xFF0A32FF),
      };

  Color get _foregroundColor => switch (level) {
        Levels.beginner => Color(0xFFD92D20),
        Levels.intermediate => Color(0xFFF79009),
        Levels.advanced => Color(0xFF2277E3),
        Levels.professional => Color(0xFFFFFFFF),
      };

  String get _translationKey => EnumToString.convertToString(level);
}
