import 'package:auto_size_text/auto_size_text.dart';
import 'package:flutter/material.dart';

class CalculateButtonRow extends StatelessWidget {
  const CalculateButtonRow({
    super.key,
    required this.styler,
    required this.label_1,
    required this.label_2,
    required this.label_3,
    required this.label_4,
  });

  final ThemeData styler;
  final String label_1;
  final String label_2;
  final String label_3;
  final String label_4;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceEvenly,
      children: [
        Expanded(
          child: CalculateButton(
            styler: styler,
            label: label_1,
          ),
        ),
        Expanded(
          child: CalculateButton(
            styler: styler,
            label: label_2,
          ),
        ),
        Expanded(child: CalculateButton(styler: styler, label: label_3)),
        Expanded(child: CalculateButton(styler: styler, label: label_4))
      ],
    );
  }
}

class CalculateButton extends StatelessWidget {
  const CalculateButton({
    super.key,
    required this.styler,
    required this.label,
  });

  final ThemeData styler;
  final String label;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.all(2.0),
      child: TextButton(
        onPressed: () {},
        style: TextButton.styleFrom(
          backgroundColor: styler.colorScheme.inversePrimary,
          shape: const RoundedRectangleBorder(borderRadius: BorderRadius.zero),
        ),
        child: Padding(
          padding: const EdgeInsets.all(24.0),
          child: AutoSizeText(
            label,
            style: styler.textTheme.titleMedium,
            maxLines: 1,
          ),
        ),
      ),
    );
  }
}
