import 'package:flutter/material.dart';
import 'package:haat_e_commerce/core/theme/app_colors.dart';
import 'package:haat_e_commerce/features/auth/presentation/pages/sign_in_screen.dart';
import 'package:haat_e_commerce/features/auth/presentation/pages/sign_up_screen.dart';

void showAuthorizeCheckSheet({required BuildContext context}) {
  showModalBottomSheet(
    showDragHandle: true,
    context: context,
    builder: (BuildContext context) {
      return Padding(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 7),
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          mainAxisSize: MainAxisSize.min,
          children: [
            CircleAvatar(
              radius: 27,
              backgroundColor: AppColors.softGreen,
              child: const Icon(
                Icons.shopping_cart,
                color: AppColors.accent,
                size: 30,
              ),
            ),

            const SizedBox(height: 16),

            Text(
              'Sign in to add cart',
              style: TextTheme.of(context).titleLarge,
            ),

            const SizedBox(height: 10),

            Text(
              'You need an account to add items to your cart and place orders. We will add this item as soon as you sign in.',
              style: TextTheme.of(context).labelMedium?.copyWith(fontSize: 14),
              textAlign: TextAlign.center,
              maxLines: 3,
            ),

            _buttonTitle(
              context: context,
              title: 'Sign in',
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => SignInScreen()),
                );
              },
            ),

            _buttonTitle(
              context: context,
              title: 'Create Account',
              isSignUp: true,
              onTap: () {
                Navigator.push(
                  context,
                  MaterialPageRoute(builder: (_) => SignUpScreen()),
                );
              },
            ),
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: Text(
                'Maybe later',
                style: TextTheme.of(context).labelMedium,
              ),
            ),

            const SizedBox(height: 10),
          ],
        ),
      );
    },
  );
}

Widget _buttonTitle({
  required BuildContext context,
  required String title,
  required VoidCallback onTap,
  bool isSignUp = false,
}) {
  return Padding(
    padding: const EdgeInsets.only(right: 15, left: 15, top: 16, bottom: 10),
    child: GestureDetector(
      onTap: onTap,
      child: Container(
        height: 50,
        width: double.infinity,
        decoration: BoxDecoration(
          color: isSignUp ? AppColors.primary : AppColors.accent,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(
            color: isSignUp ? AppColors.accent : Colors.transparent,
          ),
        ),
        child: Center(
          child: Text(
            title,
            style: TextTheme.of(context).titleMedium?.copyWith(
              color: isSignUp ? AppColors.accent : AppColors.primary,
            ),
          ),
        ),
      ),
    ),
  );
}
