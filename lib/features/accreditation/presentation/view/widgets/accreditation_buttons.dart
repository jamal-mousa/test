import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:qualiverse/routing/app_routes.dart';

import '../../../../../core/shared_widgets/custom_button.dart';
import '../../../../../core/shared_widgets/custom_text.dart';
import '../../../../../core/shared_widgets_model/button_model.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_images.dart';

// Widget for the bottom body of the accreditation screen.
class AccreditationBottomBody extends StatefulWidget {
  const AccreditationBottomBody({super.key});

  @override
  State<AccreditationBottomBody> createState() =>
      _AccreditationBottomBodyState();
}

// State for the AccreditationBottomBody widget.
class _AccreditationBottomBodyState extends State<AccreditationBottomBody> {
  // Index of the selected button.
  int selectedIndex = 0;

  @override
  Widget build(BuildContext context) {
    // Centered and fitted row of accreditation buttons.
    return Center(
      child: FittedBox(
        child: Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            // Column for software accreditation button and image.
            Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                // Software accreditation button.
                SizedBox(
                  height: 80.h,
                  child: CustomButton(
                    buttonModel: ButtonModel(
                      onPressed: () {
                        setState(() {
                          selectedIndex = 0;
                        });
                        // Navigate to department screen.
                        context.pushNamed(AppRoutes.departmentScreen);
                      },
                      backgroundColor:
                          Theme.of(context).scaffoldBackgroundColor ==
                              AppColors.white
                          ? AppColors.scaffoldLight1
                          : selectedIndex == 0
                          ? AppColors.scaffoldLight1
                          : AppColors.colorButtonDark,
                      radius: 20,
                      customText: CustomText(
                        title: "softwareAccreditation".tr(),
                        textStyle: Theme.of(context).textTheme.headlineMedium!,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                // Image for software accreditation.
                Image.asset(
                  Theme.of(context).scaffoldBackgroundColor == AppColors.white
                      ? AppImages.softwareAccreditationImageLight
                      : AppImages.softwareAccreditationImageDark,
                  height: 84.h,
                  width: 84.w,
                  fit: BoxFit.contain,
                ),
              ],
            ),
            const SizedBox(width: 90),
            // Column for institutional accreditation button and image.
            Column(
              children: [
                // Institutional accreditation button.
                SizedBox(
                  height: 80.h,
                  child: CustomButton(
                    buttonModel: ButtonModel(
                      onPressed: () {
                        setState(() {
                          selectedIndex = 1;
                        });
                      },
                      backgroundColor:
                          Theme.of(context).scaffoldBackgroundColor ==
                              AppColors.white
                          ? AppColors.colorButtonLight
                          : selectedIndex == 1
                          ? AppColors.scaffoldLight1
                          : AppColors.colorButtonDark,
                      radius: 20,
                      customText: CustomText(
                        title: "institutionalAccreditation".tr(),
                        textStyle: Theme.of(context).textTheme.headlineMedium!,
                      ),
                    ),
                  ),
                ),
                const SizedBox(height: 20),
                // Image for institutional accreditation.
                Image.asset(
                  Theme.of(context).scaffoldBackgroundColor == AppColors.white
                      ? AppImages.institutionalAccreditationImageLight
                      : AppImages.institutionalAccreditationImageDark,
                  height: 84.h,
                  width: 84.w,
                  fit: BoxFit.contain,
                ),
              ],
            ),
          ],
        ),
      ),
    );
  }
}
