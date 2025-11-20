import 'package:flutter/material.dart';
import 'package:nas_iii/core/themes/colors.dart';

class StarRatingCard extends StatelessWidget {
  final double rating;
  final int starCount;
  final double size;
  final Color filledColor;
  final Color unfilledColor;
  final bool selectable;
  final Function(int)? onRatingSelected;

  const StarRatingCard({
    super.key,
    required this.rating,
    this.starCount = 5,
    this.size = 28,
    this.filledColor = AppColors.ratingStarColor,
    this.unfilledColor = const Color(0xFFBDBDBD),
    this.selectable = false,
    this.onRatingSelected,
  });

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.center,
      children: List.generate(starCount, (index) {
        final isFilled = index < rating.floor();
        final isHalf = index < rating && index >= rating.floor();

        return GestureDetector(
          onTap: selectable
              ? () {

            onRatingSelected?.call(index + 1);
          }
              : null,
          child: Icon(
            isFilled
                ? Icons.star
                : (isHalf ? Icons.star_half : Icons.star_border),
            color: isFilled || isHalf ? filledColor : unfilledColor,
            size: size,
          ),
        );
      }),
    );
  }
}
