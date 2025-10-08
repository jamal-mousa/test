import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:go_router/go_router.dart';
import 'package:qualiverse/features/department/presentation/view/widgets/selected_year_and_department_widget.dart';
import 'package:qualiverse/routing/app_routes.dart';

import '../../../../../core/shared_widgets/custom_button.dart';
import '../../../../../core/shared_widgets/custom_text.dart';
import '../../../../../core/shared_widgets_model/button_model.dart';

// Widget to display three buttons in a row.
class ThreeButtonsOnTheSameLine extends StatelessWidget {
  const ThreeButtonsOnTheSameLine({super.key});

  @override
  Widget build(BuildContext context) {
    // Get the current locale.
    Locale locale = WidgetsBinding.instance.platformDispatcher.locale;
    // Center the content.
    return Center(
      // Constrain the width of the content.
      child: SizedBox(
        width: 590.w,
        // Arrange children in a column.
        child: Column(
          // Align children to the start of the cross axis.
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Display the selected year and department.
            const SelectedYearAndDepartmentWidget(),
            // Add some vertical spacing.
            const SizedBox(height: 80),
            // Add padding based on the locale.
            Padding(
              padding: EdgeInsets.only(
                left: locale == const Locale('ar') ? 0 : 15,
                right: locale == const Locale('ar') ? 0 : 15,
              ),
              child: SizedBox(
                height: 70.h,
                width: 225.w,
                // Display a custom button.
                child: CustomButton(
                  buttonModel: ButtonModel(
                    // Navigate to the software accreditation screen on press.
                    onPressed: () {
                      context.pushNamed(AppRoutes.softwareAccreditationScreen);
                    },
                    // Set the button's background color.
                    backgroundColor: Theme.of(
                      context,
                    ).colorScheme.onSecondaryContainer,
                    // Set the button's corner radius.
                    radius: 20,
                    customText: CustomText(
                      title: "standards".tr(),
                      textStyle: Theme.of(context).textTheme.headlineMedium!,
                    ),
                  ),
                ),
              ),
            ),
            // Add some vertical spacing.
            const SizedBox(height: 10),
          ],
        ),
      ),
    );
  }
}
