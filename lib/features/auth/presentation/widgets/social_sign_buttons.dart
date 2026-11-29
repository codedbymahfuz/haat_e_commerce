import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:haat_e_commerce/app/navigation/main_navigation_screen.dart';
import 'package:haat_e_commerce/core/helpers/animated_message.dart';
import 'package:haat_e_commerce/core/theme/app_colors.dart';
import 'package:haat_e_commerce/features/auth/presentation/bloc/auth_bloc.dart';
import 'package:haat_e_commerce/features/auth/presentation/bloc/auth_event.dart';
import 'package:haat_e_commerce/features/auth/presentation/bloc/auth_state.dart';
import 'package:haat_e_commerce/features/auth/presentation/widgets/show_loading_dialog.dart';

class SocialSignInButtons extends StatefulWidget {
  const SocialSignInButtons({super.key});

  @override
  State<SocialSignInButtons> createState() => _SocialSignInButtonsState();
}

class _SocialSignInButtonsState extends State<SocialSignInButtons> {
  bool _isDialogShowing = false;

  void _dismissLoadingDialog(BuildContext context) {
    if (!_isDialogShowing) return;

    _isDialogShowing = false;

    if (Navigator.of(context, rootNavigator: true).canPop()) {
      Navigator.of(context, rootNavigator: true).pop();
    }
  }

  @override
  Widget build(BuildContext context) {
    return Row(
      children: [
        Expanded(
          child: BlocListener<AuthBloc, AuthState>(
            listener: (context, state) {
              if (state is GoogleAuthProgress) {
                if (!_isDialogShowing) {
                  
                  _isDialogShowing = true;
                  showLoadingDialog(
                    context: context,
                    title: 'Creating your account',
                  );
                }

                return;
              }

              _dismissLoadingDialog(context);

             if (state is UserAuthorized) {
                    AnimatedMessage.show(
                      context,
                      message: 'You have successfully signed in with Google.',
                      textStyle: TextTheme.of(context).headlineSmall,
                      icon: const Icon(Icons.done, color: AppColors.accent, size: 25),
                    );

                    Navigator.push(
                      context,
                      MaterialPageRoute(
                        builder: (_) => MainNavigationScreen(userData: state.user,)
                      ),
                    );
                  }

              if (state is ErrorAuthState) {
                return AnimatedMessage.show(
                  context,
                  message: state.errorMessage,
                  textStyle: TextTheme.of(
                    context,
                  ).headlineSmall?.copyWith(color: AppColors.redColor),
                  icon: const Icon(Icons.error, color: AppColors.redColor),
                );
              }
            },
            child: _buildSocialButton(
              context: context,
              title: 'Google',
              onTap: () {
                context.read<AuthBloc>().add(GoogleSignInAuthEvent());
              },
            ),
          ),
        ),

        Expanded(
          child: _buildSocialButton(
            context: context,
            title: 'Facebook',
            onTap: () async {
              AnimatedMessage.show(
                context,
                message: "Upcoming very soon",
                icon: const Icon(Icons.upcoming),
                textStyle: TextTheme.of(context).titleMedium,
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _buildSocialButton({
    required BuildContext context,
    required String title,
    void Function()? onTap,
  }) {
    return Padding(
      padding: const EdgeInsets.only(left: 20, right: 20),
      child: GestureDetector(
        onTap: onTap,
        child: Container(
          padding: const EdgeInsets.all(10),
          decoration: BoxDecoration(
            color: AppColors.softGreen,
            borderRadius: BorderRadius.circular(10),
          ),

          child: Center(
            child: Text(title, style: TextTheme.of(context).headlineSmall),
          ),
        ),
      ),
    );
  }
}
