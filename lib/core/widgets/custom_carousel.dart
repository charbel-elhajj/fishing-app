import 'dart:io';

import 'package:carousel_slider/carousel_slider.dart';
import 'package:click_and_fish/core/style/colors.dart';
import 'package:flutter/material.dart';

class CustomCarousel extends StatefulWidget {
  CustomCarousel({
    required this.images,
    this.deleteCallback,
    super.key,
  });

  final List<File> images;
  final controller = CarouselSliderController();
  final void Function(int index)? deleteCallback;

  @override
  State<CustomCarousel> createState() => _CustomCarouselState();
}

class _CustomCarouselState extends State<CustomCarousel> {
  int _currentIndex = 0;

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        CarouselSlider(
          carouselController: widget.controller,
          items: widget.images.map((image) {
            final index = widget.images.indexOf(image);

            return Stack(
              children: [
                ClipRRect(
                  borderRadius: BorderRadius.circular(8.0),
                  child: Image.asset(
                    image.path,
                    fit: BoxFit.cover,
                    width: double.infinity,
                  ),
                ),
                if (index == _currentIndex && widget.deleteCallback != null)
                  Positioned(
                    top: 8,
                    right: 8,
                    child: GestureDetector(
                      onTap: () => widget.deleteCallback?.call(_currentIndex),
                      child: Container(
                        decoration: BoxDecoration(
                          border: Border.all(color: errorColor),
                          shape: BoxShape.circle,
                        ),
                        child: Icon(Icons.close_outlined, color: errorColor, size: 16),
                      ),
                    ),
                  ),
              ],
            );
          }).toList(),
          options: CarouselOptions(
            height: 200,
            enlargeCenterPage: true,
            autoPlay: false,
            onPageChanged: (index, reason) {
              setState(() {
                _currentIndex = index;
              });
            },
          ),
        ),
        SizedBox(height: 16),
        // Thumbnails
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: widget.images.map((image) {
            final index = widget.images.indexOf(image);
            return GestureDetector(
              onTap: () {
                setState(() {
                  _currentIndex = index;
                  widget.controller.jumpToPage(index);
                });
              },
              child: Container(
                margin: EdgeInsets.symmetric(horizontal: 4.0),
                padding: EdgeInsets.all(4),
                decoration: BoxDecoration(
                  border: Border.all(
                    color: _currentIndex == index ? Colors.blue : Colors.transparent,
                    width: 2,
                  ),
                  borderRadius: BorderRadius.circular(8),
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(8),
                  child: Image.asset(
                    image.path,
                    width: 60,
                    height: 60,
                    fit: BoxFit.cover,
                  ),
                ),
              ),
            );
          }).toList(),
        ),
      ],
    );
  }
}
