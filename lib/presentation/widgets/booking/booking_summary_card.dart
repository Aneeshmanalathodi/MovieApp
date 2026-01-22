import 'package:flutter/material.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class BookingSummaryCard extends StatelessWidget {
  final String movieTitle;
  final DateTime date;
  final String time;
  final String row;
  final List<String> seats;
  final double totalPrice;

  const BookingSummaryCard({
    Key? key,
    required this.movieTitle,
    required this.date,
    required this.time,
    required this.row,
    required this.seats,
    required this.totalPrice,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.surface,
        borderRadius: BorderRadius.circular(16),
        border: Border.all(color: AppColors.border),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Booking Summary',
            style: AppTextStyles.heading4,
          ),
          const SizedBox(height: 16),
          _buildDetailRow('Movie', movieTitle),
          const SizedBox(height: 8),
          _buildDetailRow('Date', '${date.day}/${date.month}/${date.year}'),
          const SizedBox(height: 8),
          _buildDetailRow('Time', time),
          const SizedBox(height: 8),
          _buildDetailRow('Row', row),
          const SizedBox(height: 8),
          _buildDetailRow('Seats', seats.join(', ')),
          const SizedBox(height: 16),
          const Divider(),
          const SizedBox(height: 16),
          Row(
            mainAxisAlignment: MainAxisAlignment.spaceBetween,
            children: [
              Text(
                'Total',
                style: AppTextStyles.heading4,
              ),
              Text(
                '\$${totalPrice.toStringAsFixed(2)}',
                style: AppTextStyles.heading4.copyWith(
                  color: AppColors.primary,
                ),
              ),
            ],
          ),
        ],
      ),
    );
  }

  Widget _buildDetailRow(String label, String value) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Text(
          label,
          style: AppTextStyles.bodyMedium.copyWith(
            color: AppColors.textSecondary,
          ),
        ),
        Text(
          value,
          style: AppTextStyles.bodyMedium.copyWith(
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}