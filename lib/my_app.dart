import 'package:flutter/material.dart';
import 'package:haat_e_commerce/core/route/app_route.dart';
import 'package:haat_e_commerce/core/theme/app_colors.dart';
import 'package:haat_e_commerce/core/theme/text_theme.dart';

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        useMaterial3: true,
        splashFactory: NoSplash.splashFactory,
        splashColor: Colors.transparent,
        highlightColor: Colors.transparent,
        hoverColor: Colors.transparent,

        textTheme: AppTextTheme.textTheme(),

        bottomSheetTheme: BottomSheetThemeData(
          dragHandleColor: AppColors.accent,
          backgroundColor: AppColors.grey,
          shape: const RoundedRectangleBorder(
            borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
          ),
        ),

        popupMenuTheme: PopupMenuThemeData(
          color: AppColors.primary,
          elevation: 4,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(12),
          ),
        ),
      ),

      routerConfig: appRouter,
    );
  }
}
