import 'package:flutter/material.dart';
import 'package:haat_e_commerce/core/theme/app_colors.dart';


class Description extends StatefulWidget {
  const Description({super.key});

  @override
  State<Description> createState() => _DescriptionState();
}

class _DescriptionState extends State<Description> {
  bool isExpanded = false;

  final String description =
      'Enjoy your music without distractions. These wireless over ear headphones block out background noise cancelling while soft ear cushions keep you comfortable. Experience premium sound quality with a comfortable design that makes listening enjoyable throughout the day.';

  final List<String> productHighlights = [
    'Active noise cancelling',
    'Bluetooth wireless connection',
    'Built-in microphone for calls',
    'Foldable design',
  ];

  @override
  Widget build(BuildContext context) {
    final theme = TextTheme.of(context);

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
            'Description',
            style: theme.titleMedium,
          ),

          const SizedBox(height: 4),

          Text(
            description,
            maxLines: isExpanded ? null : 3,
            overflow: isExpanded
                ? TextOverflow.visible
                : TextOverflow.ellipsis,
            style: theme.bodyMedium,
          ),

          TextButton(
            onPressed: () {
              setState(() {
                isExpanded = !isExpanded;
              });
            },
            style: TextButton.styleFrom(
              padding: EdgeInsets.zero,
              minimumSize: Size.zero,
              tapTargetSize: MaterialTapTargetSize.shrinkWrap,
            ),
            child: Text(
              isExpanded ? 'Show Less' : 'Read More',
              style: theme.titleMedium?.copyWith(
                color: AppColors.accent,
                fontSize: 14,
              ),
            ),
          ),

          const SizedBox(height: 12),

          Text(
            'Highlights',
            style: theme.titleMedium,
          ),

          const SizedBox(height: 8),

          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: List.generate(
              productHighlights.length,
              (index) {
                return Padding(
                  padding: const EdgeInsets.only(bottom: 4),
                  child: Text(
                    '• ${productHighlights[index]}',
                    style: theme.bodyMedium,
                  ),
                );
              },
            ),
          ),
        ],
      ),
    );
  }
}
