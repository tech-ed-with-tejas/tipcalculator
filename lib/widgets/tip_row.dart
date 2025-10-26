
import 'package:flutter/material.dart';

class TipRow extends StatelessWidget {
  const TipRow({
    super.key,
    required this.theme,
    required double billTotal,
    required double tipPercentage,
  }) : _billTotal = billTotal, _tipPercentage = tipPercentage;

  final ThemeData theme;
  final double _billTotal;
  final double _tipPercentage;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: Text("Tip", style: theme.textTheme.titleMedium),
        ),
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: Text(
            "\$ ${(_billTotal * _tipPercentage).toStringAsFixed(2)}",
            style: theme.textTheme.titleMedium,
          ),
        ),
      ],
    );
  }
}
