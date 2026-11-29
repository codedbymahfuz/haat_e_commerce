import 'package:flutter/material.dart';
import 'package:haat_e_commerce/core/theme/app_colors.dart';
import 'package:haat_e_commerce/features/auth/domain/entity/user_entity.dart';

class UserProfileHeader extends StatelessWidget {
  final UserEntity? userData;

  const UserProfileHeader({super.key, this.userData});

  @override
  Widget build(BuildContext context) {
    final theme = TextTheme.of(context);

    final bool guestUser = userData == null;


    return Column(
      children: [
        Container(
          height: 80,
          width: 80,
          decoration: const BoxDecoration(
            color: AppColors.softGreen,
            shape: BoxShape.circle,
          ),
          child: const Icon(Icons.person, color: Color(0xFF6B7C77), size: 35),
        ),

        const SizedBox(height: 10),

        Text(
          guestUser ? 'Guest User' : userData!.name,
          style: theme.titleLarge,
        ),

        const SizedBox(height: 5),

        Text(
          guestUser
              ? 'Sign in to access your account'
              : userData!.email ?? 'No email available',
          style: theme.labelMedium?.copyWith(fontSize: 14),
        ),
      ],
    );
  }
}
