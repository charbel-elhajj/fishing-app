import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class NumberSelector extends StatefulWidget {
  const NumberSelector({
    required this.callback,
    required this.title,
    required this.ctaText,
    this.subtitle,
    this.maxText,
    this.max,
    this.min = 0,
    this.unit,
    super.key,
  });

  @override
  _NumberSelectorState createState() => _NumberSelectorState();

  final void Function(int value) callback;
  final String title;
  final String? subtitle;
  final String ctaText;
  final int? max;
  final String? maxText;
  final int min;
  final String? unit;
}

class _NumberSelectorState extends State<NumberSelector> {
  late int _currentValue;

  @override
  void initState() {
    _currentValue = widget.min;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(16.0),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              CustomText(
                widget.title,
                type: TextType.h1,
              ),
              if (widget.subtitle != null)
                CustomText(
                  widget.subtitle!,
                  type: TextType.body,
                ),
            ],
          ),
          Column(
            children: [
              Row(
                mainAxisAlignment: MainAxisAlignment.spaceAround,
                children: [
                  _canRemove
                      ? IconButton(
                          onPressed: () {
                            setState(() {
                              if (_canRemove) {
                                _currentValue--;
                              }
                            });
                          },
                          icon: Icon(Icons.remove_circle_outline, size: 32),
                        )
                      : const SizedBox(width: 32),
                  CustomText(
                    '$_currentValue${widget.unit ?? ''}',
                    copyWith: TextStyle(fontSize: 32),
                    type: TextType.h1,
                  ),
                  _canAdd
                      ? IconButton(
                          onPressed: () {
                            setState(() {
                              if (_canAdd) {
                                _currentValue++;
                              }
                            });
                          },
                          icon: Icon(Icons.add_circle_outline, size: 32),
                        )
                      : const SizedBox(width: 32),
                ],
              ),
              if (!_canAdd && widget.maxText != null)
                CustomText(
                  widget.maxText!,
                  type: TextType.body,
                ),
            ],
          ),
          Padding(
            padding: const EdgeInsets.only(bottom: 16.0),
            child: SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  widget.callback(_currentValue);
                },
                child: Text(widget.ctaText),
              ),
            ),
          ),
        ],
      ),
    );
  }

  bool get _canRemove => _currentValue > widget.min;
  bool get _canAdd => widget.max == null || _currentValue < widget.max!;
}
