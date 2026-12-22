import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:haat_e_commerce/core/theme/app_colors.dart';
import 'package:haat_e_commerce/features/auth/presentation/pages/sign_in_screen.dart';
import 'package:haat_e_commerce/features/auth/presentation/widgets/labeled_divider.dart';
import 'package:haat_e_commerce/features/auth/presentation/widgets/social_sign_buttons.dart';

class SocialSignUpSection extends StatefulWidget {
  const SocialSignUpSection({super.key});

  @override
  State<SocialSignUpSection> createState() => _SocialSignUpSectionState();
}

class _SocialSignUpSectionState extends State<SocialSignUpSection> {
  late final TapGestureRecognizer _loginRecognizer;

  @override
  void initState() {
    super.initState();

    _loginRecognizer = TapGestureRecognizer()
      ..onTap = () {
        Navigator.push(
          context,
          MaterialPageRoute(builder: (_) => const SignInScreen()),
        );
      };
  }

  @override
  void dispose() {
    _loginRecognizer.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = TextTheme.of(context);

    return Column(
      children: [
        const LabeledDivider(),

        const SizedBox(height: 20),

        const SocialSignInButtons(),

        const SizedBox(height: 20),

        _buildSignInText(theme),
      ],
    );
  }

  Widget _buildSignInText(TextTheme theme) {
    return RichText(
      text: TextSpan(
        children: [
          TextSpan(text: 'Already have an account? ', style: theme.bodyMedium),
          TextSpan(
            text: 'Sign in',
            style: theme.titleMedium?.copyWith(
              fontSize: 13,
              color: AppColors.accent,
            ),
            recognizer: _loginRecognizer,
          ),
        ],
      ),
    );
  }
}
