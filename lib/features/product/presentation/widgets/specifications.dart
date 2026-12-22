import 'package:flutter/material.dart';
import 'package:haat_e_commerce/core/theme/app_colors.dart';

class Specifications extends StatelessWidget {
  const Specifications({super.key});

  @override
  Widget build(BuildContext context) {
    final specificationsList = [
      {"title": "Battery life", "value": "Up to 30 hours"},
      {"title": "Connectivity", "value": "Bluetooth"},
      {"title": "Noise cancelling", "value": "Active (ANC)"},
      {"title": "Warranty", "value": "1 year"},
    ];

    return Container(
      padding: const EdgeInsets.all(12),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Specifications',
            style: Theme.of(context).textTheme.titleMedium,
          ),
          const Divider(height: 16),
          ...List.generate(specificationsList.length, (index) {
            final item = specificationsList[index];
            final isLast = index == specificationsList.length - 1;

            return Column(
              children: [
                Padding(
                  padding: const EdgeInsets.symmetric(vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceBetween,
                    children: [
                      Text(
                        item["title"]!,
                        style: Theme.of(context).textTheme.bodyMedium,
                      ),
                      const SizedBox(width: 16),
                      Flexible(
                        child: Text(
                          item["value"]!,
                          textAlign: TextAlign.end,
                          style: Theme.of(
                            context,
                          ).textTheme.titleMedium?.copyWith(fontSize: 14),
                        ),
                      ),
                    ],
                  ),
                ),

                if (!isLast) const Divider(height: 1),
              ],
            );
          }),
        ],
      ),
    );
  }
}
