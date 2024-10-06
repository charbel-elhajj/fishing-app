import 'package:click_and_fish/core/style/colors.dart';
import 'package:flutter/material.dart';
import 'package:flutter_svg/svg.dart';

class ConnectionImage extends StatelessWidget {
  const ConnectionImage({super.key});

  @override
  Widget build(BuildContext context) {
    final screenHeight = MediaQuery.of(context).size.height;
    final imageHeight = screenHeight * 7 / 11;

    return Stack(
      children: [
        Image.asset(
          'assets/images/png/connection-image.png',
          height: imageHeight,
          fit: BoxFit.none,
          scale: 0.8,
        ),
        Positioned(
          left: 0,
          right: 0,
          top: 100,
          child: SvgPicture.asset(
            'assets/images/svg/logo-txt.svg',
            height: 36,
            width: 85,
            theme: SvgTheme(currentColor: primaryColor),
            colorFilter: ColorFilter.mode(primaryColor, BlendMode.srcIn),
          ),
        ),
        Positioned(
          bottom: 0,
          left: 0,
          right: 0,
          child: Container(
            height: 200,
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Theme.of(context).colorScheme.inversePrimary.withOpacity(0.1),
                  Theme.of(context).colorScheme.inversePrimary,
                ],
              ),
            ),
          ),
        ),
      ],
    );
  }
}
