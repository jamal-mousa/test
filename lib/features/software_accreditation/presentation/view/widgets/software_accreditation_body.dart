import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qualiverse/core/shared_widgets/custom_scaffold.dart';
import 'package:qualiverse/core/shared_widgets/custom_scaffold_top.dart';
import 'package:qualiverse/core/shared_widgets/custom_text.dart';
import 'package:qualiverse/core/utils/app_texts.dart';
import 'package:qualiverse/features/software_accreditation/data/models/item_model.dart';
import 'package:qualiverse/features/software_accreditation/presentation/view/widgets/grid_view_items_widget.dart';

// Define a stateless widget for the software accreditation body.
class SoftwareAccreditationBody extends StatelessWidget {
  const SoftwareAccreditationBody({super.key});

  // Build method to describe the part of the user interface represented by this widget.
  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      widget: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Display the custom scaffold top section.
          const CustomScaffoldTop(),
          // Center align the following text.
          Center(
            child: CustomText(
              title: AppTexts.softwareAccreditationEnglish,
              textStyle: Theme.of(context).textTheme.displayLarge!,
            ),
          ),
          // Add a sized box for spacing.
          const SizedBox(height: 10),
          // Center align the following text.
          Center(
            child: CustomText(
              title: AppTexts.softwareAccreditationArabic,
              // Apply custom text style.
              textStyle: Theme.of(
                context,
              ).textTheme.bodyMedium!.copyWith(fontSize: 32.sp),
            ),
          ),
          // Add a sized box for spacing.
          const SizedBox(height: 30),
          // Display grid view items.
          GridViewItemsWidget(items: softwareItems, crossAxisCount: 3),
        ],
      ),
    );
  }
}
