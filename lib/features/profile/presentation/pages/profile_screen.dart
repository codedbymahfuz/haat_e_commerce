import 'package:flutter/material.dart';
import 'package:haat_e_commerce/core/responsive/responsive_layout.dart';
import 'package:haat_e_commerce/features/auth/domain/entity/user_entity.dart';
import 'package:haat_e_commerce/features/profile/presentation/pages/layout/profile/desktop_profile_screen_layout.dart';
import 'package:haat_e_commerce/features/profile/presentation/pages/layout/profile/mobile_profile_screen_layout.dart';
import 'package:haat_e_commerce/features/profile/presentation/pages/layout/profile/tablet_profile_screen_layout.dart';

class ProfileScreen extends StatelessWidget {
  final UserEntity? userData;
  const ProfileScreen({super.key, this.userData});

  @override
  Widget build(BuildContext context) {
    return ResponsiveLayout(
      mobile: MobileProfileScreenLayout(userData: userData,),
      tablet: TabletProfileScreenLayout(userData: userData,),
      desktop: DesktopProfileScreenLayout(userData: userData,),
    );
  }
}
