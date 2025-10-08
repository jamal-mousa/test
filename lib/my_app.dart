import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qualiverse/core/theme_data/app_theme_data.dart';
import 'package:qualiverse/core/utils/app_sizes.dart';
import 'package:qualiverse/routing/router_generator.dart';

// MyApp is the root widget of the application.
class MyApp extends StatelessWidget {
  // Constructor for MyApp.
  const MyApp({super.key});

  // Build method describes the part of the user interface represented by this widget.
  @override
  Widget build(BuildContext context) {
    // ScreenUtilInit initializes screen adaptation utilities.
    return ScreenUtilInit(
      designSize: const Size(AppSizes.appWidth, AppSizes.appHeight),
      minTextAdapt: true,
      splitScreenMode: true,
      builder: (context, child) {
        return MaterialApp.router(
          // Disable the debug banner in the top-right corner.
          debugShowCheckedModeBanner: false,
          // Define the light theme for the application.
          theme: AppThemeData.lightTheme,
          // Define the dark theme for the application.
          darkTheme: AppThemeData.darkTheme,
          // Set the initial theme mode (e.g., light, dark, system).
          themeMode: ThemeMode.light,
          // Configure the router for navigation within the app.
          routerConfig: RouterGenerator.mainRoutingInOurApp,
          localizationsDelegates: context.localizationDelegates,
          supportedLocales: context.supportedLocales,
          locale: context.locale,
        );
      },
    );
  }
}
