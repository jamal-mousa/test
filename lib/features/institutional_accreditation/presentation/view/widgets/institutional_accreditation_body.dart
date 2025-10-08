import 'package:flutter/material.dart';
import 'package:flutter_screenutil/flutter_screenutil.dart';
import 'package:qualiverse/core/shared_widgets/custom_drop_button.dart';
import 'package:qualiverse/core/shared_widgets/custom_scaffold.dart';
import 'package:qualiverse/core/shared_widgets_model/drop_button_model.dart';
import 'package:qualiverse/features/institutional_accreditation/data/item_list.dart';

import '../../../../../core/shared_widgets/custom_scaffold_top.dart';
import '../../../../../core/shared_widgets/custom_text.dart';
import '../../../../../core/utils/app_texts.dart';
import '../../../../software_accreditation/presentation/view/widgets/grid_view_items_widget.dart';

class InstitutionalAccreditationBody extends StatefulWidget {
  // Constructor for InstitutionalAccreditationBody widget.
  const InstitutionalAccreditationBody({super.key});

  @override
  // Creates the mutable state for this widget at a given location in the tree.
  State<InstitutionalAccreditationBody> createState() =>
      _InstitutionalAccreditationBodyState();
}

// State class for InstitutionalAccreditationBody widget.
class _InstitutionalAccreditationBodyState
    extends State<InstitutionalAccreditationBody> {
  // Currently selected year.
  int? selectedYear;

  // List of available years for selection.
  final List<int> years = [2022, 2023, 2024, 2025];

  @override
  // Describes the part of the user interface represented by this widget.
  Widget build(BuildContext context) {
    // CustomScaffold provides a basic structure for the screen.
    return CustomScaffold(
      widget: Column(
        // Align children to the start of the cross axis.
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          const CustomScaffoldTop(),
          Center(
            child: CustomText(
              title: AppTexts.institutionalAccreditationEnglish,
              textStyle: Theme.of(context).textTheme.displayLarge!,
            ),
          ),
          const SizedBox(height: 10),
          Center(
            child: CustomText(
              title: AppTexts.institutionalAccreditationArabic,
              textStyle: Theme.of(
                context,
              ).textTheme.bodyMedium!.copyWith(fontSize: 32.sp),
            ),
          ),
          const SizedBox(height: 10),
          CustomDropButton(
            // Dropdown button for selecting a year.
            dropButtonModel: DropButtonModel(
              selectedData: selectedYear,
              listOfData: years,
              hintText: "selectedYear",
            ),
          ),
          // Adds vertical spacing.
          const SizedBox(height: 30),
          // GridView to display institutional items.
          GridViewItemsWidget(items: institutionalItems, crossAxisCount: 4),
          const SizedBox(height: 20),
        ],
      ),
    );
  }
}
