import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:go_router/go_router.dart';
import 'package:haat_e_commerce/core/theme/app_colors.dart';
import 'package:haat_e_commerce/features/auth/domain/entity/user_entity.dart';

class SplashScreen extends StatefulWidget {
  const SplashScreen({super.key});

  @override
  State<SplashScreen> createState() => _SplashScreenState();
}

class _SplashScreenState extends State<SplashScreen> {
  @override
  void initState() {
    super.initState();

    _checkAuthOnce();
  }

  Future<void> _checkAuthOnce() async {
    final user = FirebaseAuth.instance.currentUser;

    await Future.delayed(const Duration(milliseconds: 300));

    if (!mounted) return;

    if (user != null) {
      final providerId = user.providerData.first.providerId;
      String provider;

      switch (providerId) {
        case "google.com":
          provider = "Google";
          break;
        case "password":
          provider = "Email";
          break;
        case "phone":
          provider = "Phone";
          break;
        default:
          provider = "Unknown";
      }

      final userData = UserEntity(
        uid: user.uid,
        name: user.displayName ?? '',
        email: user.email,
        image: user.photoURL ?? '',
        provider: provider,
      );

      context.go('/home', extra: userData);
    } else {
      context.go('/login');
    }
  }

  @override
  Widget build(BuildContext context) {
    return Material(
      color: AppColors.primary,
      child: Column(
        mainAxisAlignment: MainAxisAlignment.center,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [CircularProgressIndicator(color: AppColors.accent)],
      ),
    );
  }
}
