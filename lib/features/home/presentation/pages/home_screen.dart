import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:haat_e_commerce/app/navigation/cubit/main_navigation_cubit.dart';
import 'package:haat_e_commerce/core/product_list/list_map.dart';
import 'package:haat_e_commerce/core/theme/app_colors.dart';
import 'package:haat_e_commerce/core/widgets/cart_button.dart';
import 'package:haat_e_commerce/core/widgets/product_card_gridview.dart';
import 'package:haat_e_commerce/core/widgets/search_box.dart';
import 'package:haat_e_commerce/core/widgets/show_authorize_check_sheet.dart';
import 'package:haat_e_commerce/features/home/presentation/pages/widgets/home_flash_deals_section.dart';
import 'package:haat_e_commerce/features/home/presentation/pages/widgets/home_categories_section.dart';
import 'package:haat_e_commerce/features/home/presentation/pages/widgets/banner_card.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  @override
  Widget build(BuildContext context) {
    final theme = TextTheme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _homeHeadLine(theme),
          const SizedBox(height: 13),
          Expanded(
            child: CustomScrollView(
              slivers: [
                SliverToBoxAdapter(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      SearchBox(maxWidth: 450),
                      const SizedBox(height: 20),

                      SizedBox(
                        height: MediaQuery.of(context).size.height * 0.2,
                        child: BannerCard(),
                      ),

                      const SizedBox(height: 20),

                      HomeCategoriesSection(),

                      const SizedBox(height: 12),

                      HomeFlashDealsSection(
                        onPressed: () {
                          context
                              .read<MainNavigationCubit>()
                              .changeTabAndCategory(1, 'all');
                        },
                      ),

                      const SizedBox(height: 10),

                      Text('Recommended for you', style: theme.titleLarge),

                      const SizedBox(height: 10),

                      ProductCardGridView(productsItem: products),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ],
      ),
    );
  }

  Widget _homeHeadLine(TextTheme theme) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Guest User', style: theme.labelMedium),
            const SizedBox(height: 4),

            Row(
              children: [
                Text('Welcome!', style: theme.titleLarge),

                TextButton(
                  onPressed: () {
                    showAuthorizeCheckSheet(context: context);
                  },
                  child: Text(
                    'Sign In',
                    style: theme.titleMedium?.copyWith(color: AppColors.accent),
                  ),
                ),
              ],
            ),
          ],
        ),
        CartButton(
          itemCount: 1,
          onTap: () {
            context.read<MainNavigationCubit>().changeTabAndCategory(3, 'all');
          },
        ),
      ],
    );
  }
}
