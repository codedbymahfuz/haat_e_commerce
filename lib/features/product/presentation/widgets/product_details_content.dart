import 'package:flutter/material.dart';
import 'package:haat_e_commerce/core/theme/app_colors.dart';
import 'package:haat_e_commerce/features/product/presentation/widgets/cart_action_section.dart';
import 'package:haat_e_commerce/features/product/presentation/widgets/description.dart';
import 'package:haat_e_commerce/features/product/presentation/widgets/product_colors_list_section.dart';
import 'package:haat_e_commerce/features/product/presentation/widgets/product_images_slider.dart';
import 'package:haat_e_commerce/features/product/presentation/widgets/stock_progress_bar.dart';
import 'package:haat_e_commerce/features/product/presentation/widgets/rating_rate_section.dart';
import 'package:haat_e_commerce/features/product/presentation/widgets/size_list_section.dart';
import 'package:haat_e_commerce/features/product/presentation/widgets/specifications.dart';
import 'package:haat_e_commerce/features/product/presentation/widgets/top_headline.dart';

class ProductDetailsContent extends StatelessWidget {
  final int productStock;
  const ProductDetailsContent({super.key, this.productStock = 10});

  @override
  Widget build(BuildContext context) {
    final theme = TextTheme.of(context);

    return Column(
      children: [
        const SizedBox(height: 20),

        const TopHeadline(),

        const SizedBox(height: 20),

        Expanded(
          child: SingleChildScrollView(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                ProductImageSlider(),

                _buildTagChip(
                  padding: const EdgeInsets.all(5),
                  color: AppColors.cardMintBg,

                  child: Text(
                    'Sonic',
                    style: theme.titleMedium?.copyWith(color: AppColors.accent),
                  ),
                ),

                const SizedBox(height: 9),

                Text('ANC Wireless Headphones', style: theme.titleLarge),

                const SizedBox(height: 9),

                Row(
                  children: [
                    Text('৳3,290', style: theme.titleLarge),
                    const SizedBox(width: 10),
                    Text(
                      '৳4,500',
                      style: theme.titleSmall?.copyWith(
                        fontSize: 16,
                        decoration: TextDecoration.lineThrough,
                      ),
                    ),
                   
                    Spacer(),
                    _buildTagChip(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 7,
                      ),
                      color: AppColors.cardCreamBg,
                      child: Row(
                        children: [
                          Icon(
                            Icons.sell_outlined,
                            size: 14,
                            color: Color(0xFF7A4100),
                          ),

                          SizedBox(width: 6),
                          Text(
                            'Save ৳1,210',
                            style: theme.titleMedium?.copyWith(
                              color: AppColors.accentBrown,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),

                const SizedBox(height: 13),

                StockProgressBar(currentStock: 10, totalStock: 100),

                const SizedBox(height: 12),

                ProductColorsListSection(),

                const SizedBox(height: 14),

                SizeListSection(),

                const SizedBox(height: 10),

                Description(),

                const SizedBox(height: 10),

                Specifications(),

               
                const SizedBox(height: 10),

                Text('Ratings', style: theme.titleMedium),
                const SizedBox(height: 10),

                RatingRateSection(),

                const SizedBox(height: 10),
              ],
            ),
          ),
        ),

        const SizedBox(height: 17),

        CartActionSection(isGuest: productStock == 0 ? true : false),
        const SizedBox(height: 7),
      ],
    );
  }

  Widget _buildTagChip({
    required EdgeInsetsGeometry padding,
    required Color color,
    required Widget child,
  }) {
    return Container(
      padding: padding,
      decoration: BoxDecoration(
        color: color,
        borderRadius: BorderRadius.circular(8.0),
      ),
      child: child,
    );
  }
}
