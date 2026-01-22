import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class SeatWidget extends StatelessWidget {
  final String seatNumber;
  final bool isSelected;
  final bool isBooked;
  final bool isAvailable;
  final VoidCallback? onTap;

  const SeatWidget({
    Key? key,
    required this.seatNumber,
    this.isSelected = false,
    this.isBooked = false,
    this.isAvailable = true,
    this.onTap,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    Color backgroundColor;
    Color textColor;

    if (isBooked) {
      backgroundColor = Colors.grey[300]!;
      textColor = Colors.grey;
    } else if (isSelected) {
      backgroundColor = AppColors.accent;
      textColor = Colors.white;
    } else if (isAvailable) {
      backgroundColor = AppColors.primary.withOpacity(0.1);
      textColor = AppColors.primary;
    } else {
      backgroundColor = Colors.grey[200]!;
      textColor = Colors.grey;
    }

    return GestureDetector(
      onTap: isBooked ? null : onTap,
      child: Container(
        width: 35,
        height: 35,
        decoration: BoxDecoration(
          color: backgroundColor,
          borderRadius: BorderRadius.circular(6),
          border: Border.all(
            color: isSelected ? AppColors.accent : AppColors.border,
          ),
        ),
        child: Center(
          child: Text(
            seatNumber,
            style: AppTextStyles.caption.copyWith(
              color: textColor,
              fontWeight: FontWeight.w600,
            ),
          ),
        ),
      ),
    );
  }
}