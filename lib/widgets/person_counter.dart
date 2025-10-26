
import 'package:flutter/material.dart';

class PersonCounter extends StatelessWidget {
  const PersonCounter({
    super.key,
    required this.theme,
    required int personCounter, required this.onIncrement, required this.onDecrement,
  }) : _personCounter = personCounter;

  final VoidCallback onIncrement;
  final VoidCallback onDecrement;

  final ThemeData theme;
  final int _personCounter;

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Padding(
          padding: const EdgeInsets.all(10.0),
          child: Text(
            "Split",
            style: theme.textTheme.titleMedium,
          ),
        ),
        Row(
          children: [
            IconButton(
              color: theme.colorScheme.primary,
              onPressed: onDecrement,
              icon: const Icon(Icons.remove),
            ),
            Text(
              "$_personCounter",
              style: theme.textTheme.titleMedium,
            ),
            IconButton(
              color: theme.colorScheme.primary,
              onPressed: onIncrement,
              icon: const Icon(Icons.add),
            ),
          ],
        ),
      ],
    );
  }
}
