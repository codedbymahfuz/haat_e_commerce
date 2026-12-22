import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:haat_e_commerce/app/navigation/cubit/main_navigation_cubit.dart';
import 'package:haat_e_commerce/core/theme/app_colors.dart';

class BannerCard extends StatelessWidget {
  const BannerCard({super.key});

  @override
  Widget build(BuildContext context) {
    final currentWidth = MediaQuery.of(context).size.width;

    final double cardWidth;
    if (currentWidth < 600) {
      cardWidth = currentWidth * 0.85;
    } else if (currentWidth < 1020) {
      cardWidth = currentWidth * 0.42;
    } else {
      cardWidth = currentWidth * 0.3;
    }

    return SizedBox(
      height: 175,
      child: ListView.builder(
        scrollDirection: Axis.horizontal,
        itemCount: 10,
        itemBuilder: (context, index) {
          return Padding(
            padding: const EdgeInsets.symmetric(horizontal: 8),
            child: _detailsBannerItem(context, cardWidth),
          );
        },
      ),
    );
  }

  Widget _detailsBannerItem(BuildContext context, double cardWidth) {
    final textTheme = Theme.of(context).textTheme;

    return Container(
      width: cardWidth,
      decoration: BoxDecoration(
        gradient: const LinearGradient(
          colors: [Color(0xFF0E7C66), Color(0xFF2DBF9F)],
        ),
        borderRadius: BorderRadius.circular(10),
      ),
      child: Stack(
        children: [
          _bannerImage(),
          _buildBannerContent(textTheme, context),
        ],
      ),
    );
  }

  Widget _buildBannerContent(TextTheme textTheme, BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 14),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            'Festive sale, up to 60% off',
            style: textTheme.headlineLarge?.copyWith(
              fontSize: 22,
              fontWeight: FontWeight.bold,
              color: AppColors.primary,
            ),
            maxLines: 2,
            overflow: TextOverflow.ellipsis,
          ),
          const SizedBox(height: 6),
          Text(
            'Ends in 3 days',
            style: textTheme.titleSmall?.copyWith(
              color: AppColors.primary,
              fontSize: 14,
            ),
          ),
          const Spacer(),
          GestureDetector(
            onTap: () {
              context.read<MainNavigationCubit>().changeTabAndCategory(
                    1,
                    'all',
                  );
            },
            child: Container(
              height: 35,
              width: 90,
              decoration: BoxDecoration(
                color: AppColors.primary,
                borderRadius: BorderRadius.circular(10),
              ),
              child: Center(
                child: Text(
                  'Shop now',
                  style: textTheme.titleMedium?.copyWith(fontSize: 14),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  Widget _bannerImage() {
    return Positioned(
      bottom: 0,
      right: 0,
      child: ClipRRect(
        borderRadius: const BorderRadius.only(
          bottomRight: Radius.circular(10),
        ),
        child: Image.asset(
          'assets/icons/gift.png',
          height: 95,
          width: 95,
          fit: BoxFit.cover,
        ),
      ),
    );
  }
}