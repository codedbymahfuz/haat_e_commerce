import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:go_router/go_router.dart';
import 'package:haat_e_commerce/core/helpers/animated_message.dart';
import 'package:haat_e_commerce/core/theme/app_colors.dart';
import 'package:haat_e_commerce/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:haat_e_commerce/features/auth/presentation/bloc/auth_event.dart';
import 'package:haat_e_commerce/features/auth/presentation/bloc/auth_state.dart';

class VerifyEmailScreen extends StatefulWidget {
  final String oobCode;

  const VerifyEmailScreen({super.key, required this.oobCode});

  @override
  State<VerifyEmailScreen> createState() => _VerifyEmailScreenState();
}

class _VerifyEmailScreenState extends State<VerifyEmailScreen> {
  @override
  void initState() {
    super.initState();

    WidgetsBinding.instance.addPostFrameCallback((_) {
      context.read<AuthBloc>().add(VerifyEmailEvent(widget.oobCode));
    });
  }

  @override
  Widget build(BuildContext context) {
    return BlocListener<AuthBloc, AuthState>(
      listener: (context, state) {
        if (state is EmailVerified) {
          context.go('/login');

          AnimatedMessage.show(
            context,
            message: 'Verify Email Successful',
            textStyle: TextTheme.of(context).headlineSmall,
            icon: const Icon(Icons.done, color: AppColors.accent, size: 25),
          );
        }

        if (state is ErrorAuthState) {
          AnimatedMessage.show(
            context,
            message: state.errorMessage,
            textStyle: TextTheme.of(
              context,
            ).headlineSmall?.copyWith(color: AppColors.redColor),
            icon: const Icon(Icons.error, color: AppColors.redColor),
          );
        }
      },
      child: Container(
        height: double.infinity,
        width: double.infinity,
        color: AppColors.primary,
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            CircularProgressIndicator(color: AppColors.accent),

            const SizedBox(height: 8),

            Text(
              'Verifying your email...',
              textAlign: TextAlign.center,
              style: TextTheme.of(
                context,
              ).titleMedium?.copyWith(color: AppColors.primary),
            ),
            const SizedBox(height: 8),
            Text(
              'Please wait a moment while we confirm your account.',
              textAlign: TextAlign.center,
              style: TextTheme.of(context).headlineLarge?.copyWith(
                color: AppColors.primary.withValues(alpha: 0.7),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
