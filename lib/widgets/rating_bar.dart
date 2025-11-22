import 'package:flutter/material.dart';

class RatingWidget extends StatelessWidget {
  final String rating;

  const RatingWidget({super.key, required this.rating});

  @override
  Widget build(BuildContext context) {
    double score = double.tryParse(rating) ?? 0.0;
    
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: List.generate(5, (index) {
        double starValue = (score / 2); 
        if (index < starValue.floor()) {
          return const Icon(Icons.star, color: Color(0xFFFF6600), size: 20); 
        } else if (index < starValue && (starValue - index) >= 0.5) {
           return const Icon(Icons.star_half, color: Color(0xFFFF6600), size: 20);
        } else {
          return const Icon(Icons.star_border, color: Colors.grey, size: 20);
        }
      }),
    );
  }
}