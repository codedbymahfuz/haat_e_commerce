import 'package:flutter/material.dart';
import 'package:haat_e_commerce/core/route/app_route.dart';
import 'package:haat_e_commerce/core/theme/text_theme.dart';


class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp.router(
      debugShowCheckedModeBanner: false,

      theme: ThemeData(
        useMaterial3: true, 
        textTheme: AppTextTheme.textTheme(),
      ),
      routerConfig: appRouter,
    );

    // MaterialApp(
    //   debugShowCheckedModeBanner: false,
    //   theme: ThemeData(
    //     useMaterial3: true,
    //     textTheme: AppTextTheme.textTheme(),
    //     routerConfig: appRouter,

    //   ),

    //  // initialRoute: '/',

    //   home: SignInScreen(),
    // );
  }
}
