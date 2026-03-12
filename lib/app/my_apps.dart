import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../core/res/routes_manager.dart';
import '../view/splash/screen/splash_screen.dart';

class MyApps extends StatelessWidget {
  const MyApps({super.key});

  @override
  Widget build(BuildContext context) {
    return ScreenUtilInit(
      designSize: const Size(375, 812),
      minTextAdapt: true,
      splitScreenMode: true,
      // Use builder only if you need to use library outside ScreenUtilInit context
      builder: (_, child) {
        return MaterialApp(
          home:  SplashScreen(),
          onGenerateRoute: RouteManager.onGenerateRoute,
          debugShowCheckedModeBanner: false,
        );
      },
    );
  }
}