import 'package:flutter/material.dart';

class StarDisplay extends StatelessWidget {
  final double value; // ejemplo: 3.5

  const StarDisplay({super.key, required this.value});

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        double current = index + 1;

        if (value >= current) {
          return const Icon(Icons.star, color: Colors.amber);
        } else if (value >= current - 0.5) {
          return const Icon(Icons.star_half, color: Colors.amber);
        } else {
          return const Icon(Icons.star_border, color: Colors.amber);
        }
      }),
    );
  }
}
