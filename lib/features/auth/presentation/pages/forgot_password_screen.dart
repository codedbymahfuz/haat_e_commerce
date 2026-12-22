import 'package:flutter/material.dart';
import 'package:haat_e_commerce/core/responsive/responsive_layout.dart';
import 'package:haat_e_commerce/core/theme/app_colors.dart';
import 'package:haat_e_commerce/features/auth/presentation/pages/layout/reset_password/desktop_reset_password_screen.dart';
import 'package:haat_e_commerce/features/auth/presentation/pages/layout/reset_password/mobile_reset_password_screen.dart';
import 'package:haat_e_commerce/features/auth/presentation/pages/layout/reset_password/tablet_reset_password_screen.dart';

class ForgotPasswordScreen extends StatelessWidget {
  const ForgotPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: AppColors.background,
      body: ResponsiveLayout(
        mobile: MobileResetPasswordScreen(),
        tablet: TabletResetPasswordScreen(),
        desktop: DesktopResetPasswordScreen(),
      ),
    );
  }
}
