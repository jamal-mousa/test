import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qualiverse/core/shared_widgets/custom_text.dart';
import 'package:qualiverse/core/shared_widgets/custom_text_form_field.dart';
import 'package:qualiverse/core/shared_widgets_model/text_field_model.dart';
import 'package:qualiverse/core/utils/my_validators.dart';

import '../../../../../core/utils/app_images.dart';
import 'login_button.dart';

// Widget for displaying login form details.
class LoginBodyDetails extends StatelessWidget {
  // Screen width for responsive layout.
  final double screenWidth;

  // Screen height for responsive layout.
  final double screenHeight;

  // Constructor for LoginBodyDetails.
  LoginBodyDetails({
    super.key,
    required this.screenWidth,
    required this.screenHeight,
  });

  // Controller for the username input field.
  final TextEditingController nameController = TextEditingController();

  // Controller for the password input field.
  final TextEditingController passwordController = TextEditingController();

  // Focus node for the password input field to manage focus.
  final FocusNode passwordNode = FocusNode();

  @override
  Widget build(BuildContext context) {
    // Main container for the login form.
    return Container(
      padding: EdgeInsets.symmetric(
        // Horizontal padding based on screen width.
        horizontal: screenWidth * 0.07,
        // Vertical padding based on screen height.
        vertical: screenHeight * 0.01,
      ),
      width: 540.w,
      decoration: BoxDecoration(
        color: Theme.of(context).focusColor,
        borderRadius: BorderRadius.circular(10.r),
      ),
      child: Column(
        // Align children to the start of the column.
        mainAxisAlignment: MainAxisAlignment.start,
        children: [
          // Application logo image.
          Image.asset(
            AppImages.logo,
            width: 155.w,
            height: 158.h,
            fit: BoxFit.contain,
          ),
          // Spacer for layout.
          const SizedBox(height: 40),

          // Custom text form field for username.
          CustomTextFormField(
            textFieldModel: TextFieldModel(
              hintText: "userName".tr(),
              // Localized hint text.
              controller: nameController,
              keyboardType: TextInputType.name,
              validator: (name) => MyValidators.displayNameValidator(name),
              onFieldSubmitted: (nextNode) {
                passwordNode.requestFocus();
              },
            ),
          ),

          // Spacer for layout.
          const SizedBox(height: 20),
          // Custom text form field for password.
          CustomTextFormField(
            textFieldModel: TextFieldModel(
              hintText: "password".tr(),
              // Localized hint text.
              controller: passwordController,
              focusNode: passwordNode,
              keyboardType: TextInputType.visiblePassword,
              validator: (password) => MyValidators.passwordValidator(password),
            ),
          ),
          // Spacer for layout.
          const SizedBox(height: 20),
          // Login button.
          const LoginButton(),
          // Spacer for layout.
          const SizedBox(height: 20),
          TextButton(
            onPressed: () {},
            child: CustomText(
              title: "forgetPassword".tr(),
              textStyle: Theme.of(
                context,
                // Text style for "Forget Password?".
              ).textTheme.displaySmall!.copyWith(fontWeight: FontWeight.w300),
            ),
          ),
        ],
      ),
    );
  }
}
