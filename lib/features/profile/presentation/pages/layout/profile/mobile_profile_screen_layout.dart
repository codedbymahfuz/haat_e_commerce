import 'package:flutter/material.dart';
import 'package:haat_e_commerce/features/auth/domain/entity/user_entity.dart';
import 'package:haat_e_commerce/features/profile/presentation/pages/widgets/profile_screen_content.dart';


class MobileProfileScreenLayout extends StatelessWidget {
   final UserEntity? userData;
  const MobileProfileScreenLayout({super.key, this.userData});

  @override
  Widget build(BuildContext context) {
    return ProfileScreenContent(userData: userData,);
  }
}
