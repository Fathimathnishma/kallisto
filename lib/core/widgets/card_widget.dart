import 'package:flutter/cupertino.dart';
import 'package:flutter/material.dart';
import 'package:kallisto/core/utils/app_colors.dart';

class PlaceCard extends StatelessWidget {
  final String title;
  final String distance;

  const PlaceCard({super.key, required this.title, required this.distance});

  @override
  Widget build(BuildContext context) {
    return Container(
      margin: const EdgeInsets.only(bottom: 14),
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: AppColors.background,
        border: Border.all(color: AppColors.grey, width: 1),
        borderRadius: BorderRadius.circular(16),
      ),

      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                title,
                style: TextStyle(
                  color: AppColors.secondary.withOpacity(0.9),
                  fontWeight: FontWeight.bold,
                  fontSize: 18,
                ),
              ),

              const SizedBox(height: 4),

              Text(
                distance,
                style: const TextStyle(color: AppColors.textSecondary),
              ),
            ],
          ),

          const Icon(Icons.north_east, color: AppColors.primary),
        ],
      ),
    );
  }
}
