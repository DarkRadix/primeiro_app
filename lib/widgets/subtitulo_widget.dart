import 'package:flutter/material.dart';

class SubtituloWidget extends StatelessWidget {
  SubtituloWidget({super.key, required this.label});

  final String label;

  @override
  Widget build(BuildContext context) {
    return  Text(
       'Aprendendo flutter',
            style: Theme.of(context).textTheme.titleSmall,
            );
  }
}