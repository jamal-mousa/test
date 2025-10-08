import 'package:flutter/material.dart';

import '../../../../../core/shared_widgets/custom_text.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_texts.dart';
import 'login_body_details.dart';

// LoginBody widget is a stateless widget that displays the main content of the login screen
class LoginBody extends StatelessWidget {
  // Constructor for LoginBody widget
  const LoginBody({super.key});

  @override
  Widget build(BuildContext context) {
    // Get screen width and height using MediaQuery
    final screenWidth = MediaQuery.of(context).size.width;
    final screenHeight = MediaQuery.of(context).size.height;
    // Return a Container widget that fills the screen
    return Container(
      width: screenWidth,
      height: screenHeight,
      // Apply a gradient or solid color background based on the current theme
      decoration: Theme.of(context).scaffoldBackgroundColor == AppColors.white
          ? const BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.centerLeft,
                end: Alignment.centerRight,
                colors: [
                  AppColors.loginBackground1,
                  AppColors.loginBackground2,
                ],
              ),
            )
          : const BoxDecoration(color: AppColors.mainBlack),
      // Add padding to the content
      child: Padding(
        padding: EdgeInsets.symmetric(
          horizontal: screenWidth * 0.08,
          vertical: screenHeight * 0.06,
        ),
        // Use SingleChildScrollView to allow scrolling if content overflows
        child: SingleChildScrollView(
          // Arrange child widgets in a column
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              // Add vertical spacing
              SizedBox(height: screenHeight * 0.05),
              // Display the English title
              CustomText(
                title: AppTexts.accreditationQualitySystemEnglish,
                textStyle: Theme.of(context).textTheme.displayLarge!,
              ),
              // Add small vertical spacing
              const SizedBox(height: 6),
              // Display the Arabic title
              CustomText(
                title: AppTexts.accreditationQualitySystemArabic,
                textStyle: Theme.of(context).textTheme.displayMedium!,
              ),
              // Add medium vertical spacing
              const SizedBox(height: 9),
              // Display the login form details
              LoginBodyDetails(
                screenWidth: screenWidth,
                screenHeight: screenHeight,
              ),
            ],
          ),
        ),
      ),
    );
  }
}
