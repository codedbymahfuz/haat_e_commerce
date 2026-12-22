import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:haat_e_commerce/core/helpers/animated_message.dart';
import 'package:haat_e_commerce/core/theme/app_colors.dart';
import 'package:haat_e_commerce/core/widgets/primary_button.dart';
import 'package:haat_e_commerce/features/auth/domain/entity/user_entity.dart';
import 'package:haat_e_commerce/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:haat_e_commerce/features/auth/presentation/bloc/auth_event.dart';
import 'package:haat_e_commerce/features/auth/presentation/bloc/auth_state.dart';
import 'package:haat_e_commerce/features/auth/presentation/pages/sign_in_screen.dart';
import 'package:haat_e_commerce/features/profile/presentation/pages/widgets/profile_stats_section.dart';
import 'package:haat_e_commerce/features/profile/presentation/pages/widgets/user_profile_header.dart';
import 'package:haat_e_commerce/features/profile/presentation/pages/widgets/settings_section.dart';


class ProfileScreenContent extends StatelessWidget {
  final UserEntity? userData;
  final bool userAuthorize;

  const ProfileScreenContent({
    super.key,
    this.userData,
    this.userAuthorize = false,
  });

  @override
  Widget build(BuildContext context) {
    final bool isAuthorized = userAuthorize || userData != null;

    return SingleChildScrollView(
      child: Padding(
        padding: const EdgeInsets.symmetric(
          horizontal: 16,
          vertical: 10,
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            const SizedBox(height: 20),

            UserProfileHeader(userData: userData),

            const SizedBox(height: 20),

            ProfileStatsSection(),

            const SizedBox(height: 5),

            SettingsSection(),

            const SizedBox(height: 20),

            if (isAuthorized)
              BlocConsumer<AuthBloc, AuthState>(
                listener: (context, state) {
                  if (state is LogOutSuccess) {
                    Navigator.pushAndRemoveUntil(
                      context,
                      MaterialPageRoute(
                        builder: (context) => const SignInScreen(),
                      ),
                      (route) => false,
                    );

                    AnimatedMessage.show(
                      context,
                      message: 'You have successfully signed out',
                      textStyle: TextTheme.of(context).headlineSmall,
                      icon: const Icon(
                        Icons.done,
                        color: AppColors.accent,
                        size: 25,
                      ),
                    );
                  }
                },
                builder: (context, state) {
                  final isLoading = state is AuthProgress;

                  return PrimaryButton(
                    title: 'Sign out',
                    isLoading: isLoading,
                    onTap: isLoading
                        ? null
                        : () {
                            context.read<AuthBloc>().add(LogoutEvent());
                          },
                  );
                },
              ),

            const SizedBox(height: 30),
          ],
        ),
      ),
    );
  }
}
