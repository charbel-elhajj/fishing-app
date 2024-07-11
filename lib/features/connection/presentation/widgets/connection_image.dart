import 'package:flutter/material.dart';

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
          width: double.infinity,
          height: imageHeight,
          fit: BoxFit.cover,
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
