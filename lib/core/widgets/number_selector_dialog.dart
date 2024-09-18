import 'package:click_and_fish/core/widgets/custom_text.dart';
import 'package:flutter/material.dart';

class NumberSelectorDialog extends StatefulWidget {
  const NumberSelectorDialog({
    required this.callback,
    required this.title,
    required this.ctaText,
    this.max,
    this.min = 0,
    super.key,
  });

  @override
  _NumberSelectorDialogState createState() => _NumberSelectorDialogState();

  final void Function(int value) callback;
  final String title;
  final String ctaText;
  final int? max;
  final int min;
}

class _NumberSelectorDialogState extends State<NumberSelectorDialog> {
  late int _currentValue;

  @override
  void initState() {
    _currentValue = widget.min;
    super.initState();
  }

  @override
  Widget build(BuildContext context) {
    return Dialog(
      child: Padding(
        padding: const EdgeInsets.all(16.0),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: [
            CustomText(
              widget.title,
              type: TextType.h1,
            ),
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceAround,
              children: [
                IconButton(
                  onPressed: () {
                    setState(() {
                      if (canRemove) {
                        _currentValue--;
                      }
                    });
                  },
                  icon: Icon(Icons.remove_circle_outline, size: 32),
                ),
                CustomText(
                  '$_currentValue',
                  copyWith: TextStyle(fontSize: 32),
                  type: TextType.h1,
                ),
                IconButton(
                  onPressed: () {
                    setState(() {
                      if (canAdd) {
                        _currentValue++;
                      }
                    });
                  },
                  icon: Icon(Icons.add_circle_outline, size: 32),
                ),
              ],
            ),
            SizedBox(
              width: double.infinity,
              child: OutlinedButton(
                onPressed: () {
                  widget.callback(_currentValue);
                  Navigator.of(context).pop();
                },
                child: Text(widget.ctaText),
              ),
            ),
          ],
        ),
      ),
    );
  }

  bool get canRemove => _currentValue > widget.min;
  bool get canAdd => widget.max == null || _currentValue < widget.max!;
}
