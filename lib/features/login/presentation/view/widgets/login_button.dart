import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qualiverse/core/utils/app_colors.dart';

import '../../../../../core/shared_widgets/custom_text.dart';

// Define a stateless widget for the login button.
class LoginButton extends StatelessWidget {
  // Constructor for LoginButton, takes an optional key.
  const LoginButton({super.key});

  @override
  Widget build(BuildContext context) {
    // Return a SizedBox to constrain the button's size.
    return SizedBox(
      width: 540.w,
      height: 56.h,
      child: ElevatedButton(
        onPressed: () {},
        style: Theme.of(context).elevatedButtonTheme.style,
        child: CustomText(
          // Set the button's text, localized to "login".
          title: "login".tr(),
          textStyle: Theme.of(
            context,
            // Apply text style, copying displaySmall and setting color to white.
          ).textTheme.displaySmall!.copyWith(color: AppColors.white),
        ),
      ),
    );
  }
}
