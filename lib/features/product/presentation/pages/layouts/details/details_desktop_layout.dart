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

class DetailsDesktopLayout extends StatefulWidget {
  const DetailsDesktopLayout({super.key});

  @override
  State<DetailsDesktopLayout> createState() => _DetailsDesktopLayoutState();
}

class _DetailsDesktopLayoutState extends State<DetailsDesktopLayout> {
  @override
  Widget build(BuildContext context) {
    final theme = TextTheme.of(context);

    return Scaffold(
      backgroundColor: AppColors.background,
      body: Padding(
        padding: const EdgeInsets.only(top: 25, bottom: 20),
        child: Center(
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 1400),
            child: Column(
              children: [
                const SizedBox(height: 20),
                const TopHeadline(),
                const SizedBox(height: 20),
                Expanded(
                  child: SingleChildScrollView(
                    child: Padding(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 20,
                        vertical: 12,
                      ),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Expanded(
                                flex: 4,
                                child: Center(child: ProductImageSlider()),
                              ),
                              const SizedBox(width: 40),
                              Expanded(
                                flex: 5,
                                child: Column(
                                  crossAxisAlignment: CrossAxisAlignment.start,
                                  children: [_productDetails(theme)],
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 24),
                          const Description(),
                          const SizedBox(height: 16),
                          const Specifications(),
                          const SizedBox(height: 16),
                          const SizedBox(height: 24),
                          Text('Ratings', style: theme.titleMedium),
                          const SizedBox(height: 12),
                          const RatingRateSection(),
                        ],
                      ),
                    ),
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _productDetails(TextTheme theme) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,

      children: [
        const SizedBox(height: 18),

        _buildTagChip(
          padding: const EdgeInsets.all(5),
          color: AppColors.cardMintBg,

          child: Text(
            'Sonic',
            style: theme.titleMedium?.copyWith(color: AppColors.accent),
          ),
        ),
        const SizedBox(height: 11),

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
            const SizedBox(width: 10),
            _buildTagChip(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 2),
              color: AppColors.cardCreamBg,
              child: Row(
                children: [
                  Icon(Icons.sell_outlined, size: 14, color: Color(0xFF7A4100)),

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

        const SizedBox(height: 10),

        ConstrainedBox(
          constraints: BoxConstraints(maxWidth: 450),
          child: StockProgressBar(currentStock: 0, totalStock: 100),
        ),

        const SizedBox(height: 12),

        ProductColorsListSection(),

        const SizedBox(height: 10),

        const SizedBox(height: 10),

        SizeListSection(),

        const SizedBox(height: 22),

        SizedBox(width: 350, child: const CartActionSection()),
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
        borderRadius: BorderRadius.circular(10),
      ),
      child: child,
    );
  }
}
