import 'package:flutter/material.dart';
import 'package:haat_e_commerce/core/theme/app_colors.dart';

class StockProgressBar extends StatelessWidget {
  final int currentStock;
  final int totalStock;
  const StockProgressBar({
    super.key,
    required this.currentStock,
    required this.totalStock,
  });

  @override
  Widget build(BuildContext context) {
    final theme = TextTheme.of(context);

    final double progress = totalStock > 0
        ? (currentStock / totalStock).clamp(0.0, 1.0)
        : 0.0;

    return progress == 0.0
        ? _buildOutOfStock(context)
        : _buildInStock(
            theme: theme,
            progress: progress,
            currentStock: currentStock,
            totalStock: totalStock,
          );
  }

  Widget _buildInStock({
    required TextTheme theme,
    required double progress,
    required int currentStock,
    required int totalStock,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: AppColors.softGreen,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: Color(0xFFCFE8DF)),
      ),

      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
        child: Column(
          children: [
            Row(
              children: [

                Container(
                  width: 10,
                  height: 10,
                  decoration: const BoxDecoration(
                    color: AppColors.accent,
                    shape: BoxShape.circle,
                    boxShadow: [
                      BoxShadow(color: Color(0x2E1F9D74), spreadRadius: 4),
                    ],
                  ),
                ),

                const SizedBox(width: 10),

                Text(
                  'In Stock',
                  style: theme.bodyMedium?.copyWith(
                    color: AppColors.accent,
                    fontWeight: FontWeight.w700,
                  ),
                ),

                Spacer(),

                Text('$currentStock/$totalStock', style: theme.labelMedium),
              ],
            ),

            const SizedBox(height: 8),

            ClipRRect(
              borderRadius: BorderRadius.circular(10),
              child: LinearProgressIndicator(
                value: progress,
                minHeight: 8,
                backgroundColor: const Color(0xFFE3EAE8),
                valueColor: AlwaysStoppedAnimation<Color>(AppColors.accent),
              ),
            ),

            const SizedBox(height: 8),
          ],
        ),
      ),
    );
  }

  Widget _buildOutOfStock(BuildContext context) {
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 12, vertical: 12),
      decoration: BoxDecoration(
        color: const Color(0xFFFDF2F0),
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: const Color(0xFFF3CFC9), width: 1),
      ),
      child: Row(
        children: [
          Icon(Icons.block, size: 18, color: Color(0xFFA12B1F)),

          SizedBox(width: 10),

          Text(
            'Out of Stock',
            style: TextTheme.of(
              context,
            ).titleMedium?.copyWith(color: Color(0xFFA12B1F)),
          ),

          Spacer(),

          Text(
            'Currently unavailable',
            style: TextTheme.of(
              context,
            ).labelMedium?.copyWith(color: Color(0xFF5A4440)),
          ),
        ],
      ),
    );
  }
}
