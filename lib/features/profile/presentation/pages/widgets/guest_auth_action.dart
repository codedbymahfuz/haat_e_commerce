import 'package:flutter/material.dart';
import 'package:haat_e_commerce/core/theme/app_colors.dart';
import 'package:haat_e_commerce/core/widgets/primary_button.dart';
import 'package:haat_e_commerce/features/auth/presentation/pages/sign_in_screen.dart';

class GuestAuthAction extends StatelessWidget {
  const GuestAuthAction({super.key});

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        PrimaryButton(
          title: 'Sign in',
          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => SignInScreen()),
            );
          },
        ),

        const SizedBox(height: 15),

        PrimaryButton(
          title: 'Create Account',
          buttonColor: AppColors.primary,
          border: Border.all(color: AppColors.accent),
          textStyle: TextTheme.of(
            context,
          ).titleMedium?.copyWith(color: AppColors.accent),

          onTap: () {
            Navigator.push(
              context,
              MaterialPageRoute(builder: (_) => SignInScreen()),
            );
          },
        ),
      ],
    );
  }
}
