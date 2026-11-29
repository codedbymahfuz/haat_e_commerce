import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:haat_e_commerce/app/navigation/main_navigation_screen.dart';
import 'package:haat_e_commerce/core/route/route_guards.dart';
import 'package:haat_e_commerce/features/auth/domain/entity/user_entity.dart';
import 'package:haat_e_commerce/features/auth/presentation/pages/sign_in_screen.dart';
import 'package:haat_e_commerce/features/auth/presentation/pages/verify_email_screen.dart';
import 'package:haat_e_commerce/features/splash/presentation/pages/splash_screen.dart';

final GoRouter appRouter = GoRouter(
  initialLocation: '/splash',

  redirect: (context, state) => handleFirebaseAuthRedirect(state),

  routes: [
    GoRoute(path: '/splash', builder: (context, state) => const SplashScreen()),

    GoRoute(path: "/login", builder: (context, state) => const SignInScreen()),

    GoRoute(
      path: '/home',
      builder: (context, state) {
        final userData = state.extra as UserEntity?;
        if (userData == null) {
          return const SplashScreen();
        }

        return MainNavigationScreen(userData: userData);
      },
    ),

    GoRoute(
      path: '/verify-email',
      builder: (context, state) {
        final oobCode = state.uri.queryParameters['oobCode'];

        if (oobCode == null || oobCode.isEmpty) {
          return const Scaffold(
            body: Center(child: Text('Invalid verification link')),
          );
        }

        return VerifyEmailScreen(oobCode: oobCode);
      },
    ),
  ],
);
