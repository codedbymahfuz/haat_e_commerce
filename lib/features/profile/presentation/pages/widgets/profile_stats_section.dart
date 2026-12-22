import 'package:flutter/material.dart';
import 'package:haat_e_commerce/core/theme/app_colors.dart';
import 'package:haat_e_commerce/features/profile/presentation/pages/widgets/guest_auth_action.dart';

class ProfileStatsSection extends StatelessWidget {
  final bool userAuthorize;
  const ProfileStatsSection({super.key, this.userAuthorize = false});

  @override
  Widget build(BuildContext context) {
    final theme = TextTheme.of(context);

    return userAuthorize
        ? Container(
            height: 65,
            width: double.infinity,
            decoration: BoxDecoration(
              color: AppColors.primary,
              borderRadius: BorderRadius.circular(12),
              border: Border.all(color: AppColors.border),
            ),

            child: Row(
              children: [
                Expanded(
                  child: _StatItem(
                    onTap: () => debugPrint('Coupon Click'),
                    title: 'Coupons',
                    count: '2',
                    theme: theme,
                  ),
                ),
                Expanded(
                  child: _StatItem(
                    onTap: () => debugPrint('Wishlist Click'),
                    title: 'Wishlist',
                    count: '5',
                    theme: theme,
                  ),
                ),
                Expanded(
                  child: _StatItem(
                    onTap: () => debugPrint('History Click'),
                    title: 'History',
                    count: '12',
                    theme: theme,
                  ),
                ),
              ],
            ),
          )
        : GuestAuthAction();
  }
}

class _StatItem extends StatelessWidget {
  const _StatItem({
    required this.onTap,
    required this.title,
    required this.count,
    required this.theme,
  });

  final VoidCallback onTap;
  final String title;
  final String count;
  final TextTheme theme;

  @override
  Widget build(BuildContext context) {
    return InkWell(
      onTap: onTap,
      borderRadius: BorderRadius.circular(12),
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        children: [
          Text(count, style: theme.titleLarge),
          const SizedBox(height: 2),
          Text(title, style: theme.labelMedium?.copyWith(fontSize: 14)),
        ],
      ),
    );
  }
}

