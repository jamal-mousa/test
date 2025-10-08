import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';

import '../../../../../core/shared_widgets/custom_text.dart';
import '../../../../../core/utils/app_colors.dart';
import '../../../../../core/utils/app_images.dart';

// Define a stateless widget for displaying accreditation definition.
class AccreditationDefinition extends StatelessWidget {
  // Constructor for the AccreditationDefinition widget.
  const AccreditationDefinition({super.key});

  @override
  Widget build(BuildContext context) {
    return SingleChildScrollView(
      scrollDirection: Axis.horizontal,
      // Row to arrange elements horizontally with space around them.
      child: IntrinsicWidth(
        child: Row(
          // Distribute space around the children.
          mainAxisAlignment: MainAxisAlignment.spaceAround,
          children: [
            // Expanded widget to take available horizontal space.
            Expanded(
              flex: 2,
              child: Row(
                // Display details with an icon and text.
                children: [
                  // CircleAvatar to display an image with a circular shape.
                  CircleAvatar(
                    // Radius of the circle.
                    radius: 40.r,
                    // Background image based on the current theme.
                    backgroundImage: AssetImage(
                      Theme.of(context).scaffoldBackgroundColor ==
                              AppColors.white
                          ? AppImages.iconYesRadiusLight
                          : AppImages.iconYesRadiusDark,
                    ),
                    backgroundColor: AppColors.transparent,
                  ),
                  // SizedBox for horizontal spacing.
                  // Add horizontal spacing.
                  const SizedBox(width: 10),
                  // Column to arrange text vertically.
                  Column(
                    // Align children to the start of the cross axis (left).
                    // Align children to the start of the cross axis.
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // CustomText widget for displaying translated title.
                      CustomText(
                        title: "accreditationQualitySystem".tr(),
                        textStyle: Theme.of(context).textTheme.titleLarge!,
                      ),
                      // SizedBox for vertical spacing.
                      const SizedBox(height: 5),
                      // CustomText widget for displaying translated body text.
                      CustomText(
                        title: "academicSystem".tr(),
                        textStyle: Theme.of(context).textTheme.bodyMedium!,
                      ),
                    ],
                  ),
                ],
              ),
            ),
            // Display an image related to accreditation.
            Image.asset(
              // Image asset path.
              AppImages.accreditationImage,
              width: 447.w,
              height: 318.h,
              fit: BoxFit.contain,
            ),
          ],
        ),
      ),
    );
  }
}
