import 'package:flutter/gestures.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:haat_e_commerce/app/navigation/main_navigation_screen.dart';
import 'package:haat_e_commerce/core/helpers/animated_message.dart';
import 'package:haat_e_commerce/core/theme/app_colors.dart';
import 'package:haat_e_commerce/core/utils/validation/validator.dart';
import 'package:haat_e_commerce/core/widgets/primary_button.dart';
import 'package:haat_e_commerce/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:haat_e_commerce/features/auth/presentation/bloc/auth_event.dart';
import 'package:haat_e_commerce/features/auth/presentation/bloc/auth_state.dart';
import 'package:haat_e_commerce/features/auth/presentation/pages/reset_mail_verify_screen.dart';
import 'package:haat_e_commerce/features/auth/presentation/pages/sign_up_screen.dart';
import 'package:haat_e_commerce/features/auth/presentation/widgets/labeled_divider.dart';
import 'package:haat_e_commerce/features/auth/presentation/widgets/login_text_field.dart';
import 'package:haat_e_commerce/features/auth/presentation/widgets/show_loading_dialog.dart';
import 'package:haat_e_commerce/features/auth/presentation/widgets/social_sign_buttons.dart';

class SignInContent extends StatefulWidget {
  const SignInContent({super.key});

  @override
  State<SignInContent> createState() => _SignInContentState();
}

class _SignInContentState extends State<SignInContent> {
  final GlobalKey<FormState> _globalKey = GlobalKey<FormState>();

  late final TapGestureRecognizer _signUpRecognizer;

  final TextEditingController _emailController =
      TextEditingController();

  final TextEditingController _passwordController =
      TextEditingController();

  bool _isDialogShowing = false;

  void _dismissLoadingDialog(BuildContext context) {
    if (_isDialogShowing &&
        Navigator.of(context, rootNavigator: true).canPop()) {
      _isDialogShowing = false;

      Navigator.of(context, rootNavigator: true).pop();
    }
  }

  @override
  void initState() {
    super.initState();

    _signUpRecognizer = TapGestureRecognizer()
      ..onTap = () {
        Navigator.push(
          context,
          MaterialPageRoute(
            builder: (_) => const SignUpScreen(),
          ),
        );
      };
  }

  @override
  void dispose() {
    _emailController.dispose();
    _passwordController.dispose();
    _signUpRecognizer.dispose();

    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = TextTheme.of(context);

    return Container(
      padding: const EdgeInsets.symmetric(
        horizontal: 15,
        vertical: 25,
      ),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.border),
      ),
      child: Padding(
        padding: const EdgeInsets.symmetric(
          vertical: 15,
          horizontal: 10,
        ),
        child: Form(
          key: _globalKey,
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            mainAxisAlignment: MainAxisAlignment.start,
            mainAxisSize: MainAxisSize.min,
            children: [
              Text(
                'Welcome to Haat',
                style: theme.titleLarge,
              ),

              const SizedBox(height: 7),

              Text(
                'Sign in to track orders and save favourites',
                style: theme.bodyMedium,
              ),

              const SizedBox(height: 15),

              AuthTextField(
                hintText: 'codedby@gmail.com',
                icon: Icons.email,
                controller: _emailController,
                validator: (value) =>
                    ValidatorTextField.emailValidCheck(
                      email: value,
                    ),
              ),

              const SizedBox(height: 10),

              AuthTextField(
                hintText: '@fluttermahfuz',
                icon: Icons.lock,
                showVisibilityToggle: true,
                controller: _passwordController,
                validator: (value) =>
                    ValidatorTextField.passwordValidCheck(
                      password: value,
                    ),
              ),

              const SizedBox(height: 10),

              
              Align(
                alignment: Alignment.centerRight,
                child: TextButton(
                  onPressed: () {
                    showResetmailVerifySheet(context: context);
                  },
                  child: Text(
                    'Forgot Password',
                    style: TextStyle(
                      color: Colors.red.shade400,
                    ),
                  ),
                ),
              ),

              const SizedBox(height: 18),

              
              BlocConsumer<AuthBloc, AuthState>(
                listener: (context, state) {
                  if (state is AuthProgress) {
                    if (!_isDialogShowing) {
                      _isDialogShowing = true;

                      showLoadingDialog(
                        context: context,
                        title: 'Signing in',
                      );
                    }
                    return;
                  }

                  _dismissLoadingDialog(context);

                  if (state is UserAuthorized) {
                    AnimatedMessage.show(
                      context,
                      message: 'You have successfully logged in.',
                      textStyle: theme.headlineSmall,
                      icon: const Icon(
                        Icons.done,
                        color: AppColors.accent,
                        size: 25,
                      ),
                    );

                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (_) => MainNavigationScreen(
                          userData: state.user,
                        ),
                      ),
                      (route) => false,
                    );
                  }

                  if (state is ErrorAuthState) {
                    AnimatedMessage.show(
                      context,
                      message: state.errorMessage,
                      textStyle: theme.headlineSmall?.copyWith(
                        color: AppColors.redColor,
                      ),
                      icon: const Icon(
                        Icons.error,
                        color: AppColors.redColor,
                      ),
                    );
                  }
                },

                builder: (context, state) {
                  final bool isLoading = state is AuthProgress;

                  return PrimaryButton(
                    isLoading: isLoading,
                    title: 'Sign in',
                    onTap: isLoading
                        ? null
                        : () {
                            if (!_globalKey.currentState!.validate()) {
                              return;
                            }

                            context.read<AuthBloc>().add(
                              LoginAuthEvent(
                                email: _emailController.text.trim(),
                                password: _passwordController.text,
                              ),
                            );
                          },
                  );
                },
              ),

              const SizedBox(height: 20),

              
              PrimaryButton(
                title: 'Continue as guest',
                buttonColor: AppColors.softGreen,
                textStyle: theme.titleMedium?.copyWith(
                  color: AppColors.accent,
                ),
                border: Border.all(
                  color: Colors.transparent,
                ),
                onTap: () async {
                  FocusScope.of(context).unfocus();

                  showDialog(
                    context: context,
                    barrierDismissible: false,
                    builder: (dialogContext) => Dialog(
                      backgroundColor: AppColors.primary,
                      elevation: 4,
                      shape: RoundedRectangleBorder(
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: Padding(
                        padding: const EdgeInsets.symmetric(
                          horizontal: 24,
                          vertical: 20,
                        ),
                        child: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            Text(
                              'Entering as Guest',
                              style: theme.titleMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: AppColors.textPrimary,
                              ),
                            ),

                            const SizedBox(height: 6),

                            Text(
                              'Setting up your workspace...',
                              style: theme.labelMedium,
                            ),
                          ],
                        ),
                      ),
                    ),
                  );

                  await Future.delayed(
                    const Duration(milliseconds: 200),
                  );

                  if (!context.mounted) return;

                  Navigator.pushAndRemoveUntil(
                    context,
                    MaterialPageRoute(
                      builder: (_) => const MainNavigationScreen(),
                    ),
                    (route) => false,
                  );
                },
              ),

              const SizedBox(height: 15),

              Center(
                child: RichText(
                  text: TextSpan(
                    children: [
                      TextSpan(
                        text: 'New to Haat? ',
                        style: theme.labelMedium,
                      ),

                      TextSpan(
                        text: 'Create account',
                        style: theme.titleMedium?.copyWith(
                          color: AppColors.accent,
                        ),
                        recognizer: _signUpRecognizer,
                      ),
                    ],
                  ),
                ),
              ),

              const SizedBox(height: 15),

              const LabeledDivider(),

              const SizedBox(height: 25),

              const SocialSignInButtons(),
            ],
          ),
        ),
      ),
    );
  }
}
