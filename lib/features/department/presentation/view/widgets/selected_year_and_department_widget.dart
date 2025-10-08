import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

import '../../../../../core/shared_widgets/custom_drop_button_and_title.dart';
import '../../../../../core/shared_widgets_model/drop_button_model.dart';

// StatefulWidget for selecting year and department.
class SelectedYearAndDepartmentWidget extends StatefulWidget {
  const SelectedYearAndDepartmentWidget({super.key});

  @override
  // Creates the mutable state for this widget.
  State<SelectedYearAndDepartmentWidget> createState() =>
      _SelectedYearAndDepartmentWidgetState();
}

// State class for SelectedYearAndDepartmentWidget.
class _SelectedYearAndDepartmentWidgetState
    extends State<SelectedYearAndDepartmentWidget> {
  // Currently selected department.
  String? selectedDepartment;

  // Currently selected year.
  int? selectedYear;

  // List of available departments.
  final List<String> departments = [
    "computerScience".tr(),
    "informationTechnology".tr(),
    "informationSystems".tr(),
    "artificialIntelligence".tr(),
  ];

  // List of available years.
  final List<int> years = [2022, 2023, 2024, 2025];

  @override
  // Describes the part of the user interface represented by this widget.
  Widget build(BuildContext context) {
    // Column widget to arrange its children vertically.
    return Column(
      // Align children to the start of the cross axis.
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        // SizedBox for spacing.
        const SizedBox(height: 10),
        CustomDropButtonAndTitle(
          dropButtonModel: DropButtonModel(
            selectedData: selectedDepartment,
            listOfData: departments,
            hintText: "selectTheDepartment",
          ),
          title: "department",
        ),
        // SizedBox for spacing.
        const SizedBox(height: 10),
        CustomDropButtonAndTitle(
          dropButtonModel: DropButtonModel(
            selectedData: selectedYear,
            listOfData: years,
            hintText: "selectedYear",
          ),
          title: "year",
        ),
      ],
    );
  }
}
