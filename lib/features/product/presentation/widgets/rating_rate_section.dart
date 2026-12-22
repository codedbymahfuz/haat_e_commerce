import 'package:flutter/material.dart';
import 'package:haat_e_commerce/core/theme/app_colors.dart';

class RatingRateSection extends StatelessWidget {
  const RatingRateSection({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      padding: EdgeInsets.only(top: 7, bottom: 7, right: 3, left: 12),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(12),
      ),
      child: Row(
        mainAxisAlignment: MainAxisAlignment.spaceBetween,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Column(
            mainAxisAlignment: MainAxisAlignment.start,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Reviews', style: Theme.of(context).textTheme.titleMedium),
              const SizedBox(height: 4),
              Row(
                children: [
                  Text(
                    '0.0',
                    style: Theme.of(
                      context,
                    ).textTheme.titleMedium?.copyWith(fontSize: 15),
                  ),
                  const SizedBox(width: 8),
                  Text(
                    '0 reviews',
                    style: Theme.of(
                      context,
                    ).textTheme.titleSmall?.copyWith(fontSize: 13),
                  ),
                ],
              ),
            ],
          ),

          Row(
            children: [
              Text('See all', style: Theme.of(context).textTheme.titleMedium?.copyWith(
                color: AppColors.accent,
                fontSize: 14,
              )),
              const SizedBox(width: 3),
              Icon(Icons.chevron_right, color: AppColors.accent),
            ],
          ),
        ],
      ),
    );
  }
}
