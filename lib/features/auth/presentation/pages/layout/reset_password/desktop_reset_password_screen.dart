import 'package:flutter/material.dart';
import 'package:haat_e_commerce/features/auth/presentation/widgets/reset_password_content.dart';

class DesktopResetPasswordScreen extends StatelessWidget {
  const DesktopResetPasswordScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Center(
      child: ConstrainedBox(
        constraints: BoxConstraints(maxWidth: 500),
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 10),
          child: SingleChildScrollView(
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                ResetPasswordContent(),
              ],
            ),
          ),
        ),
      ),
    );
  }
}