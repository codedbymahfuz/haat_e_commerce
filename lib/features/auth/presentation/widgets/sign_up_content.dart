import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:haat_e_commerce/app/app_launcher.dart';
import 'package:haat_e_commerce/core/helpers/animated_message.dart';
import 'package:haat_e_commerce/core/theme/app_colors.dart';
import 'package:haat_e_commerce/core/utils/validation/validator.dart';
import 'package:haat_e_commerce/features/auth/presentation/widgets/show_email_verification_sheet.dart';
import 'package:haat_e_commerce/core/widgets/primary_button.dart';
import 'package:haat_e_commerce/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:haat_e_commerce/features/auth/presentation/bloc/auth_event.dart';
import 'package:haat_e_commerce/features/auth/presentation/bloc/auth_state.dart';
import 'package:haat_e_commerce/features/auth/presentation/widgets/login_text_field.dart';
import 'package:haat_e_commerce/features/auth/presentation/widgets/show_loading_dialog.dart';
import 'package:haat_e_commerce/features/auth/presentation/widgets/social_sign_up_section.dart';
import 'package:haat_e_commerce/features/auth/presentation/widgets/terms_and_policy.dart';

class SignUpContent extends StatefulWidget {
  const SignUpContent({super.key});

  @override
  State<SignUpContent> createState() => _SignUpContentState();
}

class _SignUpContentState extends State<SignUpContent> {
  final GlobalKey<FormState> _globalKey = GlobalKey<FormState>();

  final TextEditingController _fullNameController = TextEditingController();
  final TextEditingController _phoneNumberController = TextEditingController();
  final TextEditingController _emailController = TextEditingController();
  final TextEditingController _passwordController = TextEditingController();

  bool isTermsAccepted = false;

  bool _isDialogShowing = false;

  void _dismissLoadingDialog(BuildContext context) {
    if (_isDialogShowing &&
        Navigator.of(context, rootNavigator: true).canPop()) {
      _isDialogShowing = false;
      Navigator.of(context, rootNavigator: true).pop();
    }
  }

  @override
  void dispose() {
    _fullNameController.dispose();
    _passwordController.dispose();
    _emailController.dispose();
    _passwordController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = TextTheme.of(context);
    return Container(
      padding: const EdgeInsets.symmetric(horizontal: 15, vertical: 25),
      decoration: BoxDecoration(
        color: AppColors.primary,
        borderRadius: BorderRadius.circular(10),
      ),
      child: Form(
        key: _globalKey,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text('Create account', style: theme.titleLarge),

            const SizedBox(height: 7),

            Text(
              'Join Haat for faster checkout and order tracking',
              style: theme.headlineLarge,
              maxLines: 2,
            ),

            const SizedBox(height: 15),

            AuthTextField(
              hintText: 'Full name',
              controller: _fullNameController,
              validator: (value) =>
                  ValidatorTextField.validNameCheck(name: value),
            ),

            const SizedBox(height: 7),

            const SizedBox(height: 7),

            AuthTextField(
              hintText: 'Email',
              controller: _emailController,
              validator: (value) =>
                  ValidatorTextField.emailValidCheck(email: value),
            ),

            const SizedBox(height: 7),

            AuthTextField(
              hintText: 'Password (min 6 characters)',
              showVisibilityToggle: true,
              controller: _passwordController,
              validator: (value) =>
                  ValidatorTextField.passwordValidCheck(password: value),
            ),

            const SizedBox(height: 7),

            TermsAndPolicy(
              onTermsChanged: (value) {
                setState(() {
                  isTermsAccepted = value;
                });
              },
            ),

            const SizedBox(height: 20),

            _createAccountSection(theme),

            const SizedBox(height: 20),

            const SocialSignUpSection(),
          ],
        ),
      ),
    );
  }

  BlocConsumer<AuthBloc, AuthState> _createAccountSection(TextTheme theme) {
    return BlocConsumer<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is AuthProgress) {
          if (!_isDialogShowing) {
            _isDialogShowing = true;
            showLoadingDialog(
              context: context,
              title: 'Creating your account..',
            );
          }

          return;
        }

        _dismissLoadingDialog(context);

        if (state is ErrorAuthState) {
          return AnimatedMessage.show(
            context,
            message: state.errorMessage,
            textStyle: theme.headlineSmall?.copyWith(color: AppColors.redColor),
            icon: const Icon(Icons.error, color: AppColors.redColor),
          );
        }
        if (state is SignUpSuccess) {
          _clearTextField();

          _isDialogShowing == false
              ? showEmailVerificationSheet(
                  context: context,
                  onTap: () async {
                    await AppLauncherHelper.openGmail();
                  },
                )
              : null;

          return AnimatedMessage.show(
            context,
            message: "We sent an email to your inbox. Please verify",
            textStyle: theme.headlineSmall,
            icon: const Icon(Icons.done, color: AppColors.accent),
          );
        }
      },

      builder: (context, state) {
        final bool isLoading = state is AuthProgress;
        return _createAccountButton(isLoading, context, theme);
      },
    );
  }

  Widget _createAccountButton(
    bool isLoading,
    BuildContext context,
    TextTheme theme,
  ) {
    return PrimaryButton(
      title: 'Create account',
      isLoading: isLoading,
      onTap: isLoading
          ? null
          : () {
              if (!_globalKey.currentState!.validate()) {
                return;
              }

              if (!isTermsAccepted) {
                AnimatedMessage.show(
                  context,
                  message: 'Terms option select please',
                  textStyle: theme.headlineSmall?.copyWith(
                    color: AppColors.redColor,
                  ),
                  icon: const Icon(Icons.error, color: AppColors.redColor),
                );

                return;
              }

              context.read<AuthBloc>().add(
                SignUpAuthEvent(
                  fullName: _fullNameController.text.trim(),
                  phoneNumber: _phoneNumberController.text.trim(),
                  email: _emailController.text.trim(),
                  password: _passwordController.text,
                ),
              );
            },
    );
  }

  void _clearTextField() {
    setState(() {
      isTermsAccepted = false;
    });

    _fullNameController.clear();
    _phoneNumberController.clear();
    _emailController.clear();
    _passwordController.clear();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      if (!mounted) return;
      _globalKey.currentState?.reset();
    });
  }
}
