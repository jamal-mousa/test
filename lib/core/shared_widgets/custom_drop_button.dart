import 'package:dropdown_button2/dropdown_button2.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qualiverse/core/shared_widgets_model/drop_button_model.dart';

// A customizable dropdown button widget.
class CustomDropButton extends StatefulWidget {
  // Constructor for CustomDropButton.
  const CustomDropButton({super.key, required this.dropButtonModel});

  // Model containing data and behavior for the dropdown button.
  final DropButtonModel dropButtonModel;

  // Creates the mutable state for this widget.
  @override
  State<CustomDropButton> createState() => _CustomDropButtonState();
}

// State class for CustomDropButton.
class _CustomDropButtonState extends State<CustomDropButton> {
  // Builds the UI for the CustomDropButton.
  @override
  Widget build(BuildContext context) {
    return SizedBox(
      width: 592.w,
      child: DropdownButton2(
        isExpanded: true,
        value: widget.dropButtonModel.selectedData,
        // Removes the default underline.
        underline: const SizedBox(),
        // Hint text displayed when no item is selected.
        hint: Text(widget.dropButtonModel.hintText.tr()),
        // List of items to display in the dropdown.
        items: widget.dropButtonModel.listOfData.map((department) {
          return DropdownMenuItem(
            value: department,
            child: Text(department.toString()),
          );
        }).toList(),
        // Callback when an item is selected.
        // Updates the selectedData in the dropButtonModel.
        onChanged: (value) {
          setState(() {
            widget.dropButtonModel.selectedData = value;
          });
        },
        buttonStyleData: ButtonStyleData(
          height: 58.h,
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.onSecondaryFixed,
            // Rounded corners for the button.
            borderRadius: BorderRadius.circular(15.r),
            border: Border.all(
              color: Theme.of(context).colorScheme.onSecondaryFixed,
            ),
          ),
        ),
        dropdownStyleData: DropdownStyleData(
          // Offset for the dropdown menu.
          offset: Offset(0, -10.h),
          decoration: BoxDecoration(
            color: Theme.of(context).colorScheme.onSecondaryFixed,
            // Rounded corners for the dropdown menu.
            borderRadius: BorderRadius.circular(20.r),
            border: Border.all(
              color: Theme.of(context).colorScheme.onSecondaryFixed,
            ),
          ),
        ),
      ),
    );
  }
}
