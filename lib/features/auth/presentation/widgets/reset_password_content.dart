import 'package:flutter/material.dart';
import 'package:haat_e_commerce/core/theme/app_colors.dart';
import 'package:haat_e_commerce/core/utils/validation/validator.dart';
import 'package:haat_e_commerce/core/widgets/primary_button.dart';
import 'package:haat_e_commerce/features/auth/presentation/widgets/login_text_field.dart';

class ResetPasswordContent extends StatefulWidget {
  const ResetPasswordContent({super.key});

  @override
  State<ResetPasswordContent> createState() => _ResetPasswordContentState();
}

class _ResetPasswordContentState extends State<ResetPasswordContent> {
  final GlobalKey<FormState> _globalKey = GlobalKey<FormState>();

  final TextEditingController _newPasswordController = TextEditingController();
  final TextEditingController _confirmPasswordController =
      TextEditingController();

  @override
  void dispose() {
    _newPasswordController.dispose();
    _confirmPasswordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = TextTheme.of(context);
    return Container(
      padding: EdgeInsets.symmetric(horizontal: 15, vertical: 40),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Form(
        key: _globalKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Reset password', style: theme.titleLarge),

            const SizedBox(height: 10),

            Text(
              'Set a new password',
              style: TextTheme.of(context).labelMedium?.copyWith(fontSize: 14),
              textAlign: TextAlign.center,
              maxLines: 3,
            ),

            const SizedBox(height: 15),

            AuthTextField(
              hintText: 'New Password',
              controller: _newPasswordController,
              keyboardType: TextInputType.number,
              showVisibilityToggle: true,
              validator: (value) =>
                  ValidatorTextField.passwordValidCheck(password: value),
            ),

            const SizedBox(height: 10),

            AuthTextField(
              hintText: 'Confirm Password',
              controller: _confirmPasswordController,
              showVisibilityToggle: true,
              validator: (value) =>
                  ValidatorTextField.confirmPasswordValidCheck(
                    newPassword: _newPasswordController.text,
                    confirmPassword: _confirmPasswordController.text,
                  ),
            ),

            const SizedBox(height: 20),

            PrimaryButton(
              title: 'Confirm',
              onTap: () {
                if (!_globalKey.currentState!.validate()) return;
              },
            ),
          ],
        ),
      ),
    );
  }
}
