import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:qualiverse/core/shared_widgets/custom_scaffold.dart';
import 'package:qualiverse/features/department/presentation/view/widgets/three_buttons_on_the_same_line.dart';

import '../../../../../core/shared_widgets/custom_scaffold_top.dart';
import '../../../../../core/shared_widgets/custom_text.dart';

// A stateless widget that represents the body of the department screen
class DepartmentBody extends StatelessWidget {
  // Constructor for the DepartmentBody widget
  const DepartmentBody({super.key});

  @override
  Widget build(BuildContext context) {
    return CustomScaffold(
      widget: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          // Custom scaffold top widget
          const CustomScaffoldTop(),
          // A sized box for spacing
          const SizedBox(height: 10),
          // Centered custom text widget for selecting department and academic year
          Center(
            child: CustomText(
              title: "SelectTheDepartmentAndAcademicYear"
                  .tr(), // Localized title
              textStyle: Theme.of(
                context,
              ).textTheme.labelLarge!, // Text style from theme
            ),
          ),
          // Widget for displaying three buttons on the same line
          const ThreeButtonsOnTheSameLine(),
        ],
      ),
    );
  }
}
