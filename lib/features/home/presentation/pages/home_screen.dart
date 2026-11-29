import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:haat_e_commerce/app/navigation/cubit/main_navigation_cubit.dart';
import 'package:haat_e_commerce/core/product_list/list_map.dart';
import 'package:haat_e_commerce/core/widgets/cart_button.dart';
import 'package:haat_e_commerce/core/widgets/product_card_gridview.dart';
import 'package:haat_e_commerce/core/widgets/search_box.dart';
import 'package:haat_e_commerce/features/auth/domain/entity/user_entity.dart';
import 'package:haat_e_commerce/features/home/presentation/pages/widgets/home_flash_deals_section.dart';
import 'package:haat_e_commerce/features/home/presentation/pages/widgets/home_categories_section.dart';
import 'package:haat_e_commerce/features/home/presentation/pages/widgets/banner_card.dart';

class HomeScreen extends StatefulWidget {
  final UserEntity? userData;

  const HomeScreen({super.key, required this.userData});

  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  UserEntity? user;

  late bool guestUser;

  @override
  void initState() {
    super.initState();
    guestUser = widget.userData == null;
    user = widget.userData;
  }

  @override
  Widget build(BuildContext context) {
    final theme = TextTheme.of(context);

    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          _homeHeadLine(theme, user, guestUser),
          const SizedBox(height: 13),
          Expanded(
            child: SingleChildScrollView(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  SearchBox(),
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
                      context.read<MainNavigationCubit>().changeTabAndCategory(
                        1,
                        'all',
                      );
                    },
                  ),

                  const SizedBox(height: 10),

                  Text('Recommended for you', style: theme.headlineMedium),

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

  Widget _homeHeadLine(
    TextTheme theme,
    UserEntity? userData,
    bool guestUser,
  ) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.spaceBetween,
      children: [
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              guestUser ? '' : 'Delivery to Sarishabari',
              style: theme.labelMedium,
            ),
            const SizedBox(height: 7),
            Text(
              guestUser
                  ? 'Welcome, Guest!'
                  : 'Welcome, ${user?.name ?? 'User'}!',
              textAlign: TextAlign.start,
              style: theme.titleMedium?.copyWith(fontSize: 17),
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
