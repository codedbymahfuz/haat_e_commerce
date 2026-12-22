import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:haat_e_commerce/app/navigation/cubit/main_navigation_cubit.dart';
import 'package:haat_e_commerce/app/navigation/cubit/main_navigation_state.dart';
import 'package:haat_e_commerce/core/product_list/list_map.dart';
import 'package:haat_e_commerce/core/theme/app_colors.dart';
import 'package:haat_e_commerce/core/widgets/cart_button.dart';
import 'package:haat_e_commerce/core/widgets/product_card_gridview.dart';
import 'package:haat_e_commerce/core/widgets/search_box.dart';

class ProductShopScreen extends StatefulWidget {
  const ProductShopScreen({super.key});

  @override
  State<ProductShopScreen> createState() => _ProductShopScreenState();
}

class _ProductShopScreenState extends State<ProductShopScreen> {
  String selectedSort = 'Default';

  final List<String> categories = [
    'All',
    'Gadgets',
    'Fashion',
    'Home',
    'Beauty',
  ];

  final List<String> sortOptions = [
    'Default',
    'Popular',
    'Newest',
    'Top Rated',
    'Price: Low to High',
    'Price: High to Low',
  ];

  @override
  Widget build(BuildContext context) {
    final theme = TextTheme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
      child: Column(
        children: [
          _buildHeader(),
          const SizedBox(height: 20),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                children: [
                  _buildCategoryList(theme),
                  const SizedBox(height: 18),
                  Row(
                    children: [
                      Text(
                        '${products.length} products',
                        style: theme.titleSmall?.copyWith(fontSize: 14),
                      ),

                      const Spacer(),

                      _buildSortDropdown(theme),
                    ],
                  ),
                  const SizedBox(height: 10),
                  ProductCardGridView(productsItem: products),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildCategoryList(TextTheme theme) {
    return BlocBuilder<MainNavigationCubit, MainNavigationState>(
      builder: (context, state) {
        final current = state.selectedCategory.toLowerCase();
        return SingleChildScrollView(
          scrollDirection: Axis.horizontal,
          child: Row(
            children: categories.map((category) {
              final isSelected = current == category.toLowerCase();

              return _buildCategoryButton(
                buttonName: category,
                theme: theme,
                isSelect: isSelected,
                onTap: () {
                  context.read<MainNavigationCubit>().changeTabAndCategory(
                    1,
                    category.toLowerCase(),
                  );
                },
              );
            }).toList(),
          ),
        );
      },
    );
  }

 Widget _buildSortDropdown(TextTheme theme) {
  return Align(
    alignment: Alignment.centerRight, 
    child: PopupMenuButton<String>(
      onSelected: (String newValue) {
        setState(() {
          selectedSort = newValue;
        });
      },
      offset: const Offset(0, 50), 
      itemBuilder: (BuildContext context) {
        return sortOptions.map((String value) {
          return PopupMenuItem<String>(
            value: value,
            child: Row(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Icon(Icons.label_outline, size: 20),
                const SizedBox(width: 8),
                Text(
                  value,
                  style: theme.titleMedium?.copyWith(
                    fontWeight: FontWeight.w400,
                    fontSize: 14,
                  ),
                ),
              ],
            ),
          );
        }).toList();
      },
      
      child: Container(
        height: 45,
        padding: const EdgeInsets.only(left: 12, right: 8),
        decoration: BoxDecoration(
          color: AppColors.primary,
          borderRadius: BorderRadius.circular(12),
          border: Border.all(color: AppColors.border, width: 1),
        ),
        child: Row(
          mainAxisSize: MainAxisSize.min, 
          children: [
            Text(
              selectedSort,
              style: theme.titleMedium?.copyWith(
                fontWeight: FontWeight.w400,
                fontSize: 14,
              ),
            ),
            const SizedBox(width: 4), 
            const Icon(
              Icons.arrow_drop_down,
              size: 26,
              color: AppColors.textPrimary,
            ),
          ],
        ),
      ),
    ),
  );
}

  Widget _buildCategoryButton({
    required String buttonName,
    required TextTheme theme,
    required void Function() onTap,
    bool isSelect = false,
  }) {
    return Padding(
      padding: const EdgeInsets.only(right: 12),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 13),
          decoration: BoxDecoration(
            color: isSelect ? AppColors.softGreen : AppColors.primary,
            borderRadius: BorderRadius.circular(10),
            border: Border.all(
              color: isSelect ? AppColors.accent : AppColors.border,
            ),
          ),
          child: Text(buttonName, style: theme.titleMedium),
        ),
      ),
    );
  }

  Widget _buildHeader() {
    return Row(
      children: [
        const Expanded(child: SearchBox()),
        const SizedBox(width: 15),
        CartButton(
          padding: const EdgeInsets.all(12),
          itemCount: 2,
          onTap: () {
            context.read<MainNavigationCubit>().changeTabAndCategory(3, 'all');
          },
        ),
      ],
    );
  }
}
