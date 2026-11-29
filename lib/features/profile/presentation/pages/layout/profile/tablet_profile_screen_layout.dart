import 'package:flutter/material.dart';
import 'package:haat_e_commerce/features/auth/domain/entity/user_entity.dart';
import 'package:haat_e_commerce/features/profile/presentation/pages/widgets/profile_screen_content.dart';

class TabletProfileScreenLayout extends StatelessWidget {
   final UserEntity? userData;
  const TabletProfileScreenLayout({super.key, this.userData});

  @override
  Widget build(BuildContext context) {
    return Center(
        child: ConstrainedBox(constraints: BoxConstraints(
          maxWidth: 500
        ), child: ProfileScreenContent(userData: userData,),),
      );
  }
}