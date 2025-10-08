import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qualiverse/core/utils/app_colors.dart';
import 'package:qualiverse/features/software_accreditation/data/models/item_model.dart';

import '../../../../../core/shared_widgets/custom_text.dart';

// Define a stateless widget called ItemWidget.
class ItemWidget extends StatelessWidget {
  // Constructor for ItemWidget, takes an ItemModel as a required parameter.
  const ItemWidget({super.key, required this.itemModel});

  // Declare a final variable to hold the ItemModel.
  final ItemModel itemModel;

  @override
  Widget build(BuildContext context) {
    // Get the current locale of the device.
    Locale locale = WidgetsBinding.instance.platformDispatcher.locale;
    // Return a GestureDetector to handle tap events.
    return GestureDetector(
      onTap: itemModel.onTap,
      // Use a SizedBox to define the width and height of the widget.
      child: SizedBox(
        width: 267.w,
        height: 100.h,
        // Use a Card widget for the item's background and shape.
        child: Card(
          color: Theme.of(context).colorScheme.onSecondaryFixed,
          shape: OutlineInputBorder(
            borderRadius: BorderRadius.circular(25.r),
            borderSide: BorderSide.none,
          ),
          // Center the content within the Card.
          child: Center(
            // Use a ListTile to display the item's title and image.
            child: ListTile(
              // Display the item's title using a CustomText widget.
              title: CustomText(
                title: itemModel.title.tr(),
                textStyle: Theme.of(context).textTheme.bodySmall!,
              ),
              // Display the item's image on the leading side if the locale is not Arabic.
              leading: locale == const Locale('ar')
                  ? const SizedBox()
                  : Image.asset(
                      Theme.of(context).scaffoldBackgroundColor ==
                              AppColors.white
                          ? itemModel.imageLight
                          : itemModel.imageDark,
                      height: 49.h,
                      width: 49.w,
                      fit: BoxFit.contain,
                    ),
              // Display the item's image on the trailing side if the locale is Arabic.
              trailing: locale == const Locale('ar')
                  ? Image.asset(
                      Theme.of(context).scaffoldBackgroundColor ==
                              AppColors.white
                          ? itemModel.imageLight
                          : itemModel.imageDark,
                      height: 49.h,
                      width: 49.w,
                      fit: BoxFit.contain,
                    )
                  : const SizedBox(),
            ),
          ),
        ),
      ),
    );
  }
}
